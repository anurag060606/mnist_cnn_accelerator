module fully_connected_layer #(
    parameter NUM_INPUT=48,
    NUM_OUTPUT=10,
    BITS=8
) (
    input clk, 
    input rst_n, 
    input valid_in,
    input [11:0] data_in1, data_in2, data_in3,
    output [11:0] data_out,
    output valid_out_fc
);
    localparam singleChannelIn=16;

    reg signed [13:0] buffer [0:NUM_INPUT-1];
    reg buffer_filled;
    reg [$clog2(NUM_INPUT)-1:0] buffer_indx;
    reg [3:0] neuron_indx;

    wire signed [13:0] sig_data_in1, sig_data_in2, sig_data_in3;

    assign sig_data_in1 = (data_in1[11] == 1) ? {2'b11, data_in1} : {2'b00, data_in1};
    assign sig_data_in2 = (data_in2[11] == 1) ? {2'b11, data_in2} : {2'b00, data_in2};
    assign sig_data_in3 = (data_in3[11] == 1) ? {2'b11, data_in3} : {2'b00, data_in3};

    reg valid_out_fc_tmp0, valid_out_fc_tmp1, valid_out_fc_tmp2, valid_out_fc_tmp3, valid_out_fc_tmp4, valid_out_fc_tmp5;
    
    reg signed [BITS-1:0] weight [0:NUM_INPUT*NUM_OUTPUT-1];
    reg signed [BITS-1:0] bias [0:NUM_OUTPUT-1];

    initial
    begin
        $readmemh("RTL_modules/fc_weight.mem", weight);
        $readmemh("RTL_modules/fc_bias.mem", bias);
    end

    reg signed [19:0] calc_out_tmp0, calc_out_tmp1, calc_out_tmp2, calc_out_tmp3,
                      calc_out_tmp4, calc_out_tmp5, calc_out_tmp6, calc_out_tmp7,
                      calc_out_tmp8, calc_out_tmp9, calc_out_tmp10, calc_out_tmp11,
                      calc_out_tmp12, calc_out_tmp13, calc_out_tmp14, calc_out_tmp15,
                      calc_out_tmp16, calc_out_tmp17, calc_out_tmp18, calc_out_tmp19,
                      calc_out_tmp20, calc_out_tmp21, calc_out_tmp22, calc_out_tmp23,
                      calc_out_tmp24, calc_out_tmp25, calc_out_tmp26, calc_out_tmp27,
                      calc_out_tmp28, calc_out_tmp29, calc_out_tmp30, calc_out_tmp31,
                      calc_out_tmp32, calc_out_tmp33, calc_out_tmp34, calc_out_tmp35,
                      calc_out_tmp36, calc_out_tmp37, calc_out_tmp38, calc_out_tmp39,
                      calc_out_tmp40, calc_out_tmp41, calc_out_tmp42, calc_out_tmp43,
                      calc_out_tmp44, calc_out_tmp45, calc_out_tmp46;

    wire signed [19:0] calc_out;

    integer i;
    always @(posedge clk) 
    begin
        if(~rst_n) 
        begin
            for(i=0;i<NUM_INPUT;i=i+1)
            begin
                buffer[i]<=0;
            end
            valid_out_fc_tmp0<=0;
            buffer_filled<=0;
            buffer_indx<=0;
            neuron_indx<=0;
        end
        else
        begin
            if (valid_out_fc_tmp0 == 1)
            begin
                valid_out_fc_tmp0 <= 0;
            end

            if(valid_in)
            begin
                if(~buffer_filled)
                begin
                    buffer[buffer_indx]<=sig_data_in1;
                    buffer[singleChannelIn+buffer_indx]<=sig_data_in2;
                    buffer[singleChannelIn*2 + buffer_indx]<=sig_data_in3;
                    buffer_indx<=buffer_indx+1'b1;
                    if(buffer_indx==singleChannelIn-1)
                    begin
                        buffer_filled<=1'b1;
                        buffer_indx<=0;
                        valid_out_fc_tmp0<=1;
                    end
                end
                else 
                begin
                    neuron_indx<=neuron_indx+1'b1;
                    if(neuron_indx==NUM_OUTPUT-1)
                        neuron_indx<=0;
                    valid_out_fc_tmp0<=1;
                end
            end
        end
    end

    always @(posedge clk)
    begin
        if(~rst_n)
        begin
            calc_out_tmp0 <= 0;
            calc_out_tmp1 <= 0;
            calc_out_tmp2 <= 0;
            calc_out_tmp3 <= 0;
            calc_out_tmp4 <= 0;
            calc_out_tmp5 <= 0;
            calc_out_tmp6 <= 0;
            calc_out_tmp7 <= 0;
            calc_out_tmp8 <= 0;
            calc_out_tmp9 <= 0;
            calc_out_tmp10 <= 0;
            calc_out_tmp11 <= 0;
            calc_out_tmp12 <= 0;
            calc_out_tmp13 <= 0;
            calc_out_tmp14 <= 0;
            calc_out_tmp15 <= 0;
            calc_out_tmp16 <= 0;
            calc_out_tmp17 <= 0;
            calc_out_tmp18 <= 0;
            calc_out_tmp19 <= 0;
            calc_out_tmp20 <= 0;
            calc_out_tmp21 <= 0;
            calc_out_tmp22 <= 0;
            calc_out_tmp23 <= 0;
            calc_out_tmp24 <= 0;
        end
        else 
        begin
            calc_out_tmp0 <= weight[neuron_indx * NUM_INPUT] * buffer[0] + weight[neuron_indx * NUM_INPUT + 1] * buffer[1];
            calc_out_tmp1 <= weight[neuron_indx * NUM_INPUT + 2] * buffer[2] + weight[neuron_indx * NUM_INPUT + 3] * buffer[3];
            calc_out_tmp2 <= weight[neuron_indx * NUM_INPUT + 4] * buffer[4] + weight[neuron_indx * NUM_INPUT + 5] * buffer[5];
            calc_out_tmp3 <= weight[neuron_indx * NUM_INPUT + 6] * buffer[6] + weight[neuron_indx * NUM_INPUT + 7] * buffer[7];
            calc_out_tmp4 <= weight[neuron_indx * NUM_INPUT + 8] * buffer[8] + weight[neuron_indx * NUM_INPUT + 9] * buffer[9];
            calc_out_tmp5 <= weight[neuron_indx * NUM_INPUT + 10] * buffer[10] + weight[neuron_indx * NUM_INPUT + 11] * buffer[11];
            calc_out_tmp6 <= weight[neuron_indx * NUM_INPUT + 12] * buffer[12] + weight[neuron_indx * NUM_INPUT + 13] * buffer[13];
            calc_out_tmp7 <= weight[neuron_indx * NUM_INPUT + 14] * buffer[14] + weight[neuron_indx * NUM_INPUT + 15] * buffer[15];
            calc_out_tmp8 <= weight[neuron_indx * NUM_INPUT + 16] * buffer[16] + weight[neuron_indx * NUM_INPUT + 17] * buffer[17];
            calc_out_tmp9 <= weight[neuron_indx * NUM_INPUT + 18] * buffer[18] + weight[neuron_indx * NUM_INPUT + 19] * buffer[19];
            calc_out_tmp10 <= weight[neuron_indx * NUM_INPUT + 20] * buffer[20] + weight[neuron_indx * NUM_INPUT + 21] * buffer[21];
            calc_out_tmp11 <= weight[neuron_indx * NUM_INPUT + 22] * buffer[22] + weight[neuron_indx * NUM_INPUT + 23] * buffer[23];
            calc_out_tmp12 <= weight[neuron_indx * NUM_INPUT + 24] * buffer[24] + weight[neuron_indx * NUM_INPUT + 25] * buffer[25];
            calc_out_tmp13 <= weight[neuron_indx * NUM_INPUT + 26] * buffer[26] + weight[neuron_indx * NUM_INPUT + 27] * buffer[27];
            calc_out_tmp14 <= weight[neuron_indx * NUM_INPUT + 28] * buffer[28] + weight[neuron_indx * NUM_INPUT + 29] * buffer[29];
            calc_out_tmp15 <= weight[neuron_indx * NUM_INPUT + 30] * buffer[30] + weight[neuron_indx * NUM_INPUT + 31] * buffer[31];
            calc_out_tmp16 <= weight[neuron_indx * NUM_INPUT + 32] * buffer[32] + weight[neuron_indx * NUM_INPUT + 33] * buffer[33];
            calc_out_tmp17 <= weight[neuron_indx * NUM_INPUT + 34] * buffer[34] + weight[neuron_indx * NUM_INPUT + 35] * buffer[35];
            calc_out_tmp18 <= weight[neuron_indx * NUM_INPUT + 36] * buffer[36] + weight[neuron_indx * NUM_INPUT + 37] * buffer[37];
            calc_out_tmp19 <= weight[neuron_indx * NUM_INPUT + 38] * buffer[38] + weight[neuron_indx * NUM_INPUT + 39] * buffer[39];
            calc_out_tmp20 <= weight[neuron_indx * NUM_INPUT + 40] * buffer[40] + weight[neuron_indx * NUM_INPUT + 41] * buffer[41];
            calc_out_tmp21 <= weight[neuron_indx * NUM_INPUT + 42] * buffer[42] + weight[neuron_indx * NUM_INPUT + 43] * buffer[43];
            calc_out_tmp22 <= weight[neuron_indx * NUM_INPUT + 44] * buffer[44] + weight[neuron_indx * NUM_INPUT + 45] * buffer[45];
            calc_out_tmp23 <= weight[neuron_indx * NUM_INPUT + 46] * buffer[46] + weight[neuron_indx * NUM_INPUT + 47] * buffer[47];
            calc_out_tmp24 <= bias[neuron_indx];
        end
    end
    always @(posedge clk)
    begin
        if(~rst_n)
        begin
            calc_out_tmp25 <= 0;
            calc_out_tmp26 <= 0;
            calc_out_tmp27 <= 0;
            calc_out_tmp28 <= 0;
            calc_out_tmp29 <= 0;
            calc_out_tmp30 <= 0;
            calc_out_tmp31 <= 0;
            calc_out_tmp32 <= 0;
            calc_out_tmp33 <= 0;
            calc_out_tmp34 <= 0;
            calc_out_tmp35 <= 0;
            calc_out_tmp36 <= 0;
        end
        else
        begin
            calc_out_tmp25 <= calc_out_tmp0 + calc_out_tmp1;
            calc_out_tmp26 <= calc_out_tmp2 + calc_out_tmp3;
            calc_out_tmp27 <= calc_out_tmp4 + calc_out_tmp5;
            calc_out_tmp28 <= calc_out_tmp6 + calc_out_tmp7;
            calc_out_tmp29 <= calc_out_tmp8 + calc_out_tmp9;
            calc_out_tmp30 <= calc_out_tmp10 + calc_out_tmp11;
            calc_out_tmp31 <= calc_out_tmp12 + calc_out_tmp13;
            calc_out_tmp32 <= calc_out_tmp14 + calc_out_tmp15;
            calc_out_tmp33 <= calc_out_tmp16 + calc_out_tmp17;
            calc_out_tmp34 <= calc_out_tmp18 + calc_out_tmp19;
            calc_out_tmp35 <= calc_out_tmp20 + calc_out_tmp21;
            calc_out_tmp36 <= calc_out_tmp22 + calc_out_tmp23 + calc_out_tmp24;
        end
    end

    always @(posedge clk)
    begin
        if(~rst_n)
        begin
            calc_out_tmp37 <= 0;
            calc_out_tmp38 <= 0;
            calc_out_tmp39 <= 0;
            calc_out_tmp40 <= 0;
            calc_out_tmp41 <= 0;
            calc_out_tmp42 <= 0;
        end
        else
        begin
            calc_out_tmp37 <= calc_out_tmp25 + calc_out_tmp26;
            calc_out_tmp38 <= calc_out_tmp27 + calc_out_tmp28;
            calc_out_tmp39 <= calc_out_tmp29 + calc_out_tmp30;
            calc_out_tmp40 <= calc_out_tmp31 + calc_out_tmp32;
            calc_out_tmp41 <= calc_out_tmp33 + calc_out_tmp34;
            calc_out_tmp42 <= calc_out_tmp35 + calc_out_tmp36;
        end
    end

    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_tmp43 <= 0;
            calc_out_tmp44 <= 0;
            calc_out_tmp45 <= 0;
        end
        else
        begin
            calc_out_tmp43 <= calc_out_tmp37 + calc_out_tmp38;
            calc_out_tmp44 <= calc_out_tmp39 + calc_out_tmp40;
            calc_out_tmp45 <= calc_out_tmp41 + calc_out_tmp42;
        end
    end

    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            calc_out_tmp46 <= 0;
        end
        else
        begin
            calc_out_tmp46 <= calc_out_tmp43 + calc_out_tmp44 + calc_out_tmp45;
        end
    end

    assign calc_out = calc_out_tmp46;
    assign data_out =calc_out[18:7];

    always @(posedge clk)
    begin
        if (~rst_n)
        begin
            valid_out_fc_tmp1 <= 0;
            valid_out_fc_tmp2 <= 0;
            valid_out_fc_tmp3 <= 0;
            valid_out_fc_tmp4 <= 0;
            valid_out_fc_tmp5 <= 0;
        end
        else
        begin
            valid_out_fc_tmp1 <= valid_out_fc_tmp0;
            valid_out_fc_tmp2 <= valid_out_fc_tmp1;
            valid_out_fc_tmp3 <= valid_out_fc_tmp2;
            valid_out_fc_tmp4 <= valid_out_fc_tmp3;
            valid_out_fc_tmp5 <= valid_out_fc_tmp4;
        end
    end

    assign valid_out_fc = valid_out_fc_tmp5;

endmodule