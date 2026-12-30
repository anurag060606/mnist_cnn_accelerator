module convolution_2_calculation #(
    parameter WEIGHT_1 = "RTL_modules/conv2_weight_11.mem",
                  WEIGHT_2 = "RTL_modules/conv2_weight_12.mem",
                  WEIGHT_3 = "RTL_modules/conv2_weight_13.mem",
                  BITS=8
) (
    input wire clk, 
    input wire rst_n, 
    input wire valid_out_buf,
    input wire signed [11:0] out_1_0, out_1_1, out_1_2, out_1_3, out_1_4, out_1_5, out_1_6, out_1_7, out_1_8, out_1_9, 
                            out_1_10, out_1_11, out_1_12, out_1_13, out_1_14, out_1_15, out_1_16, out_1_17, out_1_18, out_1_19, out_1_20,
                            out_1_21, out_1_22, out_1_23, out_1_24,

                            out_2_0, out_2_1, out_2_2, out_2_3, out_2_4, out_2_5, out_2_6, out_2_7, out_2_8, out_2_9,
                            out_2_10, out_2_11, out_2_12, out_2_13, out_2_14, out_2_15, out_2_16, out_2_17, out_2_18, out_2_19, out_2_20,
                            out_2_21, out_2_22, out_2_23, out_2_24,

                            out_3_0, out_3_1, out_3_2, out_3_3, out_3_4, out_3_5, out_3_6, out_3_7, out_3_8, out_3_9,
                            out_3_10, out_3_11, out_3_12, out_3_13, out_3_14, out_3_15, out_3_16, out_3_17, out_3_18, out_3_19, out_3_20,
                            out_3_21, out_3_22, out_3_23, out_3_24,
    output wire [13:0] convolution_out,
    output wire valid_out_calc
);
    wire signed [19:0] calc_out, calc_out_1, calc_out_2, calc_out_3;


    localparam KERNEL_DIM=5;
    localparam NUM_CHANNEL=3;

    reg signed [BITS-1:0] weight_1 [0:KERNEL_DIM*KERNEL_DIM-1]; //weights can be positive or negative both
    reg signed [BITS-1:0] weight_2 [0:KERNEL_DIM*KERNEL_DIM-1];//weights can be positive or negative both
    reg signed [BITS-1:0] weight_3 [0:KERNEL_DIM*KERNEL_DIM-1];//weights can be positive or negative both

    reg signed [BITS-1:0] biases [0:NUM_CHANNEL-1];

    //worst case is that maximum pixel value from out_n is 255 that is multiplied with maximum weight value that is 127 (because of signed 8 bit representation
    //so multipying them gives 255*127=32385 now tmp_22 adds 25 such numbers so worse case addition value is 25*32385 which can be handled by 20 bits only so all the following wires are 20 bits)
    reg signed [19:0] calc_out_1_tmp0, calc_out_1_tmp1, calc_out_1_tmp2, calc_out_1_tmp3,
                      calc_out_1_tmp4, calc_out_1_tmp5, calc_out_1_tmp6, calc_out_1_tmp7,
                      calc_out_1_tmp8, calc_out_1_tmp9, calc_out_1_tmp10, calc_out_1_tmp11,
                      calc_out_1_tmp12, calc_out_1_tmp13, calc_out_1_tmp14, calc_out_1_tmp15,
                      calc_out_1_tmp16, calc_out_1_tmp17, calc_out_1_tmp18, calc_out_1_tmp19,
                      calc_out_1_tmp20, calc_out_1_tmp21, calc_out_1_tmp22;
    reg signed [19:0] calc_out_2_tmp0, calc_out_2_tmp1, calc_out_2_tmp2, calc_out_2_tmp3,
                      calc_out_2_tmp4, calc_out_2_tmp5, calc_out_2_tmp6, calc_out_2_tmp7,
                      calc_out_2_tmp8, calc_out_2_tmp9, calc_out_2_tmp10, calc_out_2_tmp11,
                      calc_out_2_tmp12, calc_out_2_tmp13, calc_out_2_tmp14, calc_out_2_tmp15,
                      calc_out_2_tmp16, calc_out_2_tmp17, calc_out_2_tmp18, calc_out_2_tmp19,
                      calc_out_2_tmp20, calc_out_2_tmp21, calc_out_2_tmp22;
    reg signed [19:0] calc_out_3_tmp0, calc_out_3_tmp1, calc_out_3_tmp2, calc_out_3_tmp3,
                      calc_out_3_tmp4, calc_out_3_tmp5, calc_out_3_tmp6, calc_out_3_tmp7,
                      calc_out_3_tmp8, calc_out_3_tmp9, calc_out_3_tmp10, calc_out_3_tmp11,
                      calc_out_3_tmp12, calc_out_3_tmp13, calc_out_3_tmp14, calc_out_3_tmp15,
                      calc_out_3_tmp16, calc_out_3_tmp17, calc_out_3_tmp18, calc_out_3_tmp19,
                      calc_out_3_tmp20, calc_out_3_tmp21, calc_out_3_tmp22;

    wire signed [11:0] expanded_biases [0:NUM_CHANNEL-1];//convert to signed so verilog doesnt get confused

    reg valid_out_calc_tmp0, valid_out_calc_tmp1, valid_out_calc_tmp2, valid_out_calc_tmp3;


    initial
    begin
        $readmemh(WEIGHT_1, weight_1);
        $readmemh(WEIGHT_2, weight_2);
        $readmemh(WEIGHT_3, weight_3);
        //$readmemh("conv1_bias.mem", biases);
    end


    //convert to signed
    //already signed from previous layer
    // assign expanded_data[0]  = {1'd0, out_0};
    // assign expanded_data[1]  = {1'd0, out_1};
    // assign expanded_data[2]  = {1'd0, out_2};
    // assign expanded_data[3]  = {1'd0, out_3};
    // assign expanded_data[4]  = {1'd0, out_4};
    // assign expanded_data[5]  = {1'd0, out_5};
    // assign expanded_data[6]  = {1'd0, out_6};
    // assign expanded_data[7]  = {1'd0, out_7};
    // assign expanded_data[8]  = {1'd0, out_8};
    // assign expanded_data[9]  = {1'd0, out_9};
    // assign expanded_data[10] = {1'd0, out_10};
    // assign expanded_data[11] = {1'd0, out_11};
    // assign expanded_data[12] = {1'd0, out_12};
    // assign expanded_data[13] = {1'd0, out_13};
    // assign expanded_data[14] = {1'd0, out_14};
    // assign expanded_data[15] = {1'd0, out_15};
    // assign expanded_data[16] = {1'd0, out_16};
    // assign expanded_data[17] = {1'd0, out_17};
    // assign expanded_data[18] = {1'd0, out_18};
    // assign expanded_data[19] = {1'd0, out_19};
    // assign expanded_data[20] = {1'd0, out_20};
    // assign expanded_data[21] = {1'd0, out_21};
    // assign expanded_data[22] = {1'd0, out_22};
    // assign expanded_data[23] = {1'd0, out_23};
    // assign expanded_data[24] = {1'd0, out_24};

    // assign expanded_biases[0]=(biases[0][7])?{4'b1111, biases[0]}:{4'b0000, biases[0]};
    // assign expanded_biases[1]=(biases[1][7])?{4'b1111, biases[1]}:{4'b0000, biases[1]};
    // assign expanded_biases[2]=(biases[2][7])?{4'b1111, biases[2]}:{4'b0000, biases[2]};


    //******************convolution 1 ke liye*******************
    //stage 1--------------------------------
    always @(posedge clk)
    begin
        if(!rst_n)begin
            calc_out_1_tmp0 <= 0;
            calc_out_1_tmp1 <= 0;
            calc_out_1_tmp2 <= 0;
            calc_out_1_tmp3 <= 0;
            calc_out_1_tmp4 <= 0;
            calc_out_1_tmp5 <= 0;
            calc_out_1_tmp6 <= 0;
            calc_out_1_tmp7 <= 0;
            calc_out_1_tmp8 <= 0;
            calc_out_1_tmp9 <= 0;
            calc_out_1_tmp10 <= 0;
            calc_out_1_tmp11 <= 0;
            calc_out_1_tmp12 <= 0;
        end else begin
            calc_out_1_tmp0  <= out_1_0*weight_1[0]   + out_1_1*weight_1[1];
            calc_out_1_tmp1  <= out_1_2*weight_1[2]   + out_1_3*weight_1[3];
            calc_out_1_tmp2  <= out_1_4*weight_1[4]   + out_1_5*weight_1[5];
            calc_out_1_tmp3  <= out_1_6*weight_1[6]   + out_1_7*weight_1[7];
            calc_out_1_tmp4  <= out_1_8*weight_1[8]   + out_1_9*weight_1[9];
            calc_out_1_tmp5  <= out_1_10*weight_1[10] + out_1_11*weight_1[11];
            calc_out_1_tmp6  <= out_1_12*weight_1[12] + out_1_13*weight_1[13];
            calc_out_1_tmp7  <= out_1_14*weight_1[14] + out_1_15*weight_1[15];
            calc_out_1_tmp8  <= out_1_16*weight_1[16] + out_1_17*weight_1[17];
            calc_out_1_tmp9  <= out_1_18*weight_1[18] + out_1_19*weight_1[19];
            calc_out_1_tmp10 <= out_1_20*weight_1[20] + out_1_21*weight_1[21];
            calc_out_1_tmp11 <= out_1_22*weight_1[22] + out_1_23*weight_1[23];
            calc_out_1_tmp12 <= out_1_24*weight_1[24];
        end
    end
    //stage 2----------------------------------------
    always @(posedge clk) begin
        if(!rst_n) begin
            calc_out_1_tmp13 <= 0;
            calc_out_1_tmp14 <= 0;
            calc_out_1_tmp15 <= 0;
            calc_out_1_tmp16 <= 0;
            calc_out_1_tmp17 <= 0;
            calc_out_1_tmp18 <= 0;
        end else begin
            calc_out_1_tmp13 <= calc_out_1_tmp0 + calc_out_1_tmp1;
            calc_out_1_tmp14 <= calc_out_1_tmp2 + calc_out_1_tmp3;
            calc_out_1_tmp15 <= calc_out_1_tmp4 + calc_out_1_tmp5;
            calc_out_1_tmp16 <= calc_out_1_tmp6 + calc_out_1_tmp7;
            calc_out_1_tmp17 <= calc_out_1_tmp8 + calc_out_1_tmp9;
            calc_out_1_tmp18 <= calc_out_1_tmp10 + calc_out_1_tmp11 + calc_out_1_tmp12;
        end
    end
    //stage 3----------------------------------------------
    always @(posedge clk) 
    begin
        if (~rst_n)
        begin
            calc_out_1_tmp19 <= 0;
            calc_out_1_tmp20 <= 0;
            calc_out_1_tmp21 <= 0;
        end
        else
        begin
            calc_out_1_tmp19 <= calc_out_1_tmp13 + calc_out_1_tmp14;
            calc_out_1_tmp20 <= calc_out_1_tmp15 + calc_out_1_tmp16;
            calc_out_1_tmp21 <= calc_out_1_tmp17 + calc_out_1_tmp18;
        end
    end
    //stage4-------------------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_1_tmp22 <= 0;
        end
        else
        begin
            calc_out_1_tmp22 <= calc_out_1_tmp19 + calc_out_1_tmp20 + calc_out_1_tmp21;
        end
    end

    assign calc_out_1=calc_out_1_tmp22;

    //******************convolution 2 ke liye*******************
    // stage 1-------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_2_tmp0 <= 0;
            calc_out_2_tmp1 <= 0;
            calc_out_2_tmp2 <= 0;
            calc_out_2_tmp3 <= 0;
            calc_out_2_tmp4 <= 0;
            calc_out_2_tmp5 <= 0;
            calc_out_2_tmp6 <= 0;
            calc_out_2_tmp7 <= 0;
            calc_out_2_tmp8 <= 0;
            calc_out_2_tmp9 <= 0;
            calc_out_2_tmp10 <= 0;
            calc_out_2_tmp11 <= 0;
            calc_out_2_tmp12 <= 0;
        end
        else
        begin
            calc_out_2_tmp0  <= out_2_0*weight_2[0]   + out_2_1*weight_2[1];
            calc_out_2_tmp1  <= out_2_2*weight_2[2]   + out_2_3*weight_2[3];
            calc_out_2_tmp2  <= out_2_4*weight_2[4]   + out_2_5*weight_2[5];
            calc_out_2_tmp3  <= out_2_6*weight_2[6]   + out_2_7*weight_2[7];
            calc_out_2_tmp4  <= out_2_8*weight_2[8]   + out_2_9*weight_2[9];
            calc_out_2_tmp5  <= out_2_10*weight_2[10] + out_2_11*weight_2[11];
            calc_out_2_tmp6  <= out_2_12*weight_2[12] + out_2_13*weight_2[13];
            calc_out_2_tmp7  <= out_2_14*weight_2[14] + out_2_15*weight_2[15];
            calc_out_2_tmp8  <= out_2_16*weight_2[16] + out_2_17*weight_2[17];
            calc_out_2_tmp9  <= out_2_18*weight_2[18] + out_2_19*weight_2[19];
            calc_out_2_tmp10 <= out_2_20*weight_2[20] + out_2_21*weight_2[21];
            calc_out_2_tmp11 <= out_2_22*weight_2[22] + out_2_23*weight_2[23];
            calc_out_2_tmp12 <= out_2_24*weight_2[24];
        end
    end
    //stage2------------------------------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_2_tmp13 <= 0;
            calc_out_2_tmp14 <= 0;
            calc_out_2_tmp15 <= 0;
            calc_out_2_tmp16 <= 0;
            calc_out_2_tmp17 <= 0;
            calc_out_2_tmp18 <= 0;
        end
        else
        begin
            calc_out_2_tmp13 <= calc_out_2_tmp0 + calc_out_2_tmp1;
            calc_out_2_tmp14 <= calc_out_2_tmp2 + calc_out_2_tmp3;
            calc_out_2_tmp15 <= calc_out_2_tmp4 + calc_out_2_tmp5;
            calc_out_2_tmp16 <= calc_out_2_tmp6 + calc_out_2_tmp7;
            calc_out_2_tmp17 <= calc_out_2_tmp8 + calc_out_2_tmp9;
            calc_out_2_tmp18 <= calc_out_2_tmp10 + calc_out_2_tmp11 + calc_out_2_tmp12;
        end
    end
    //stage3-----------------------------------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_2_tmp19 <= 0;
            calc_out_2_tmp20 <= 0;
            calc_out_2_tmp21 <= 0;
        end
        else
        begin
            calc_out_2_tmp19 <= calc_out_2_tmp13 + calc_out_2_tmp14;
            calc_out_2_tmp20 <= calc_out_2_tmp15 + calc_out_2_tmp16;
            calc_out_2_tmp21 <= calc_out_2_tmp17 + calc_out_2_tmp18;
        end
    end
    //stage 4---------------------------------------------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_2_tmp22 <= 0;
        end
        else
        begin
            calc_out_2_tmp22 <= calc_out_2_tmp19 + calc_out_2_tmp20 + calc_out_2_tmp21;
        end
    end
    assign calc_out_2 = calc_out_2_tmp22;

    //******************convolution 3 ke liye*******************
    //stage 1------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_3_tmp0 <= 0;
            calc_out_3_tmp1 <= 0;
            calc_out_3_tmp2 <= 0;
            calc_out_3_tmp3 <= 0;
            calc_out_3_tmp4 <= 0;
            calc_out_3_tmp5 <= 0;
            calc_out_3_tmp6 <= 0;
            calc_out_3_tmp7 <= 0;
            calc_out_3_tmp8 <= 0;
            calc_out_3_tmp9 <= 0;
            calc_out_3_tmp10 <= 0;
            calc_out_3_tmp11 <= 0;
            calc_out_3_tmp12 <= 0;
        end
        else
        begin
            calc_out_3_tmp0  <= out_3_0*weight_3[0]   + out_3_1*weight_3[1];
            calc_out_3_tmp1  <= out_3_2*weight_3[2]   + out_3_3*weight_3[3];
            calc_out_3_tmp2  <= out_3_4*weight_3[4]   + out_3_5*weight_3[5];
            calc_out_3_tmp3  <= out_3_6*weight_3[6]   + out_3_7*weight_3[7];
            calc_out_3_tmp4  <= out_3_8*weight_3[8]   + out_3_9*weight_3[9];
            calc_out_3_tmp5  <= out_3_10*weight_3[10] + out_3_11*weight_3[11];
            calc_out_3_tmp6  <= out_3_12*weight_3[12] + out_3_13*weight_3[13];
            calc_out_3_tmp7  <= out_3_14*weight_3[14] + out_3_15*weight_3[15];
            calc_out_3_tmp8  <= out_3_16*weight_3[16] + out_3_17*weight_3[17];
            calc_out_3_tmp9  <= out_3_18*weight_3[18] + out_3_19*weight_3[19];
            calc_out_3_tmp10 <= out_3_20*weight_3[20] + out_3_21*weight_3[21];
            calc_out_3_tmp11 <= out_3_22*weight_3[22] + out_3_23*weight_3[23];
            calc_out_3_tmp12 <= out_3_24*weight_3[24];
        end
    end
    //stage 2------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_3_tmp13 <= 0;
            calc_out_3_tmp14 <= 0;
            calc_out_3_tmp15 <= 0;
            calc_out_3_tmp16 <= 0;
            calc_out_3_tmp17 <= 0;
            calc_out_3_tmp18 <= 0;
        end
        else
        begin
            calc_out_3_tmp13 <= calc_out_3_tmp0 + calc_out_3_tmp1;
            calc_out_3_tmp14 <= calc_out_3_tmp2 + calc_out_3_tmp3;
            calc_out_3_tmp15 <= calc_out_3_tmp4 + calc_out_3_tmp5;
            calc_out_3_tmp16 <= calc_out_3_tmp6 + calc_out_3_tmp7;
            calc_out_3_tmp17 <= calc_out_3_tmp8 + calc_out_3_tmp9;
            calc_out_3_tmp18 <= calc_out_3_tmp10 + calc_out_3_tmp11 + calc_out_3_tmp12;
        end
    end
    //stage 3------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_3_tmp19 <= 0;
            calc_out_3_tmp20 <= 0;
            calc_out_3_tmp21 <= 0;
        end
        else
        begin
            calc_out_3_tmp19 <= calc_out_3_tmp13 + calc_out_3_tmp14;
            calc_out_3_tmp20 <= calc_out_3_tmp15 + calc_out_3_tmp16;
            calc_out_3_tmp21 <= calc_out_3_tmp17 + calc_out_3_tmp18;
        end
    end
    //stage 4------------------------------
    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_3_tmp22 <= 0;
        end
        else 
        begin
            calc_out_3_tmp22 <= calc_out_3_tmp19 + calc_out_3_tmp20 + calc_out_3_tmp21;
        end
    end
    assign calc_out_3 = calc_out_3_tmp22;

    assign calc_out=calc_out_1+calc_out_2+calc_out_3;
    assign convolution_out=calc_out[19:6]; //14bit

    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            valid_out_calc_tmp0 <= 0;
        end
        else
        begin
            // Toggling Valid Output Signal
            if (valid_out_buf == 1)
            begin
                if (valid_out_calc_tmp0 == 1)
                    valid_out_calc_tmp0 <= 0;
                else
                    valid_out_calc_tmp0 <= 1;
            end
        end
    end

    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            valid_out_calc_tmp1 <= 0;
            valid_out_calc_tmp2 <= 0;
            valid_out_calc_tmp3 <= 0;
        end
        else
        begin
            valid_out_calc_tmp1 <= valid_out_calc_tmp0;
            valid_out_calc_tmp2 <= valid_out_calc_tmp1;
            valid_out_calc_tmp3 <= valid_out_calc_tmp2;
        end
    end

    assign valid_out_calc = valid_out_calc_tmp3;
endmodule