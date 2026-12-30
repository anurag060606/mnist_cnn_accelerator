module convolution_2_layer 
(
    input wire clk, rst_n, valid_in, 
    input wire [11:0] max_value_1, max_value_2, max_value_3,
    output wire [11:0] conv2_out1, conv2_out2, conv2_out3,
    output wire valid_out_conv2
);

    localparam NUM_CHANNEL=3;

    wire [11:0] data_out1_0, data_out1_1, data_out1_2, data_out1_3, data_out1_4,
                data_out1_5, data_out1_6, data_out1_7, data_out1_8, data_out1_9,
                data_out1_10, data_out1_11, data_out1_12, data_out1_13, data_out1_14,
                data_out1_15, data_out1_16, data_out1_17, data_out1_18, data_out1_19,
                data_out1_20, data_out1_21, data_out1_22, data_out1_23, data_out1_24;
    wire        valid_out1_buf;

    wire [11:0] data_out2_0, data_out2_1, data_out2_2, data_out2_3, data_out2_4,
                data_out2_5, data_out2_6, data_out2_7, data_out2_8, data_out2_9,
                data_out2_10, data_out2_11, data_out2_12, data_out2_13, data_out2_14,
                data_out2_15, data_out2_16, data_out2_17, data_out2_18, data_out2_19,
                data_out2_20, data_out2_21, data_out2_22, data_out2_23, data_out2_24;
    wire        valid_out2_buf;

    wire [11:0] data_out3_0, data_out3_1, data_out3_2, data_out3_3, data_out3_4,
                data_out3_5, data_out3_6, data_out3_7, data_out3_8, data_out3_9,
                data_out3_10, data_out3_11, data_out3_12, data_out3_13, data_out3_14,
                data_out3_15, data_out3_16, data_out3_17, data_out3_18, data_out3_19,
                data_out3_20, data_out3_21, data_out3_22, data_out3_23, data_out3_24;
    wire        valid_out3_buf;

    wire signed [13:0] conv_out_1, conv_out_2, conv_out_3;


    wire valid_out_calc_1, valid_out_calc_2, valid_out_calc_3;
    assign valid_out_conv2 = valid_out_calc_1 & valid_out_calc_2 & valid_out_calc_3;


    assign valid_out_buf = valid_out1_buf & valid_out2_buf & valid_out3_buf;

    reg  signed [7:0]  bias     [0:NUM_CHANNEL-1];
    wire signed [11:0] expanded_bias [0:NUM_CHANNEL-1];


    convolution_2_buffer 
    #(
        .WIDTH(12),
        .HEIGHT(12),
        .BITS(12)
    ) conv2_buf1
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in), 
        .d_in(max_value_1),
        .out_0(data_out1_0),
        .out_1(data_out1_1),
        .out_2(data_out1_2),
        .out_3(data_out1_3),
        .out_4(data_out1_4),
        .out_5(data_out1_5),
        .out_6(data_out1_6),
        .out_7(data_out1_7),
        .out_8(data_out1_8),
        .out_9(data_out1_9),
        .out_10(data_out1_10),
        .out_11(data_out1_11),
        .out_12(data_out1_12),
        .out_13(data_out1_13),
        .out_14(data_out1_14),
        .out_15(data_out1_15),
        .out_16(data_out1_16),
        .out_17(data_out1_17),
        .out_18(data_out1_18),
        .out_19(data_out1_19),
        .out_20(data_out1_20),
        .out_21(data_out1_21),
        .out_22(data_out1_22),
        .out_23(data_out1_23),
        .out_24(data_out1_24),
        .valid_out(valid_out1_buf)

    );

    convolution_2_buffer 
    #(
        .WIDTH(12),
        .HEIGHT(12),
        .BITS(12)
    ) conv2_buf2
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .d_in(max_value_2),
        .out_0(data_out2_0),
        .out_1(data_out2_1),
        .out_2(data_out2_2),
        .out_3(data_out2_3),
        .out_4(data_out2_4),
        .out_5(data_out2_5),
        .out_6(data_out2_6),
        .out_7(data_out2_7),
        .out_8(data_out2_8),
        .out_9(data_out2_9),
        .out_10(data_out2_10),
        .out_11(data_out2_11),
        .out_12(data_out2_12),
        .out_13(data_out2_13),
        .out_14(data_out2_14),
        .out_15(data_out2_15),
        .out_16(data_out2_16),
        .out_17(data_out2_17),
        .out_18(data_out2_18),
        .out_19(data_out2_19),
        .out_20(data_out2_20),
        .out_21(data_out2_21),
        .out_22(data_out2_22),
        .out_23(data_out2_23),
        .out_24(data_out2_24),
        .valid_out(valid_out2_buf)

    );

    convolution_2_buffer 
    #(
        .WIDTH(12),
        .HEIGHT(12),
        .BITS(12)
    ) conv2_buf3
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .d_in(max_value_3),
        .out_0(data_out3_0),
        .out_1(data_out3_1),
        .out_2(data_out3_2),
        .out_3(data_out3_3),
        .out_4(data_out3_4),
        .out_5(data_out3_5),
        .out_6(data_out3_6),
        .out_7(data_out3_7),
        .out_8(data_out3_8),
        .out_9(data_out3_9),
        .out_10(data_out3_10),
        .out_11(data_out3_11),
        .out_12(data_out3_12),
        .out_13(data_out3_13),
        .out_14(data_out3_14),
        .out_15(data_out3_15),
        .out_16(data_out3_16),
        .out_17(data_out3_17),
        .out_18(data_out3_18),
        .out_19(data_out3_19),
        .out_20(data_out3_20),
        .out_21(data_out3_21),
        .out_22(data_out3_22),
        .out_23(data_out3_23),
        .out_24(data_out3_24),
        .valid_out(valid_out3_buf)
    );

    convolution_2_calculation 
    #(
        .WEIGHT_1("RTL_modules/conv2_weight_11.mem"),
        .WEIGHT_2("RTL_modules/conv2_weight_12.mem"),
        .WEIGHT_3("RTL_modules/conv2_weight_13.mem")
    ) conv2_calc1
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_out_buf(valid_out_buf),
        .out_1_0(data_out1_0),
        .out_1_1(data_out1_1),
        .out_1_2(data_out1_2),
        .out_1_3(data_out1_3),
        .out_1_4(data_out1_4),
        .out_1_5(data_out1_5),
        .out_1_6(data_out1_6),
        .out_1_7(data_out1_7),
        .out_1_8(data_out1_8),
        .out_1_9(data_out1_9),
        .out_1_10(data_out1_10),
        .out_1_11(data_out1_11),
        .out_1_12(data_out1_12),
        .out_1_13(data_out1_13),
        .out_1_14(data_out1_14),
        .out_1_15(data_out1_15),
        .out_1_16(data_out1_16),
        .out_1_17(data_out1_17),
        .out_1_18(data_out1_18),
        .out_1_19(data_out1_19),
        .out_1_20(data_out1_20),
        .out_1_21(data_out1_21),
        .out_1_22(data_out1_22),
        .out_1_23(data_out1_23),
        .out_1_24(data_out1_24),
        .out_2_0(data_out2_0),
        .out_2_1(data_out2_1),
        .out_2_2(data_out2_2),
        .out_2_3(data_out2_3),
        .out_2_4(data_out2_4),
        .out_2_5(data_out2_5),
        .out_2_6(data_out2_6),
        .out_2_7(data_out2_7),
        .out_2_8(data_out2_8),
        .out_2_9(data_out2_9),
        .out_2_10(data_out2_10),
        .out_2_11(data_out2_11),
        .out_2_12(data_out2_12),
        .out_2_13(data_out2_13),
        .out_2_14(data_out2_14),
        .out_2_15(data_out2_15),
        .out_2_16(data_out2_16),
        .out_2_17(data_out2_17),
        .out_2_18(data_out2_18),
        .out_2_19(data_out2_19),
        .out_2_20(data_out2_20),
        .out_2_21(data_out2_21),
        .out_2_22(data_out2_22),
        .out_2_23(data_out2_23),
        .out_2_24(data_out2_24),
        .out_3_0(data_out3_0),
        .out_3_1(data_out3_1),
        .out_3_2(data_out3_2),
        .out_3_3(data_out3_3),
        .out_3_4(data_out3_4),
        .out_3_5(data_out3_5),
        .out_3_6(data_out3_6),
        .out_3_7(data_out3_7),
        .out_3_8(data_out3_8),
        .out_3_9(data_out3_9),
        .out_3_10(data_out3_10),
        .out_3_11(data_out3_11),
        .out_3_12(data_out3_12),
        .out_3_13(data_out3_13),
        .out_3_14(data_out3_14),
        .out_3_15(data_out3_15),
        .out_3_16(data_out3_16),
        .out_3_17(data_out3_17),
        .out_3_18(data_out3_18),
        .out_3_19(data_out3_19),
        .out_3_20(data_out3_20),
        .out_3_21(data_out3_21),
        .out_3_22(data_out3_22),
        .out_3_23(data_out3_23),
        .out_3_24(data_out3_24),
        .convolution_out(conv_out_1),
        .valid_out_calc(valid_out_calc_1)        
    );

    
    convolution_2_calculation 
    #(
        .WEIGHT_1("RTL_modules/conv2_weight_21.mem"),
        .WEIGHT_2("RTL_modules/conv2_weight_22.mem"),
        .WEIGHT_3("RTL_modules/conv2_weight_23.mem")
    ) conv2_calc2
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_out_buf(valid_out_buf),
        .out_1_0(data_out1_0),
        .out_1_1(data_out1_1),
        .out_1_2(data_out1_2),
        .out_1_3(data_out1_3),
        .out_1_4(data_out1_4),
        .out_1_5(data_out1_5),
        .out_1_6(data_out1_6),
        .out_1_7(data_out1_7),
        .out_1_8(data_out1_8),
        .out_1_9(data_out1_9),
        .out_1_10(data_out1_10),
        .out_1_11(data_out1_11),
        .out_1_12(data_out1_12),
        .out_1_13(data_out1_13),
        .out_1_14(data_out1_14),
        .out_1_15(data_out1_15),
        .out_1_16(data_out1_16),
        .out_1_17(data_out1_17),
        .out_1_18(data_out1_18),
        .out_1_19(data_out1_19),
        .out_1_20(data_out1_20),
        .out_1_21(data_out1_21),
        .out_1_22(data_out1_22),
        .out_1_23(data_out1_23),
        .out_1_24(data_out1_24),
        .out_2_0(data_out2_0),
        .out_2_1(data_out2_1),
        .out_2_2(data_out2_2),
        .out_2_3(data_out2_3),
        .out_2_4(data_out2_4),
        .out_2_5(data_out2_5),
        .out_2_6(data_out2_6),
        .out_2_7(data_out2_7),
        .out_2_8(data_out2_8),
        .out_2_9(data_out2_9),
        .out_2_10(data_out2_10),
        .out_2_11(data_out2_11),
        .out_2_12(data_out2_12),
        .out_2_13(data_out2_13),
        .out_2_14(data_out2_14),
        .out_2_15(data_out2_15),
        .out_2_16(data_out2_16),
        .out_2_17(data_out2_17),
        .out_2_18(data_out2_18),
        .out_2_19(data_out2_19),
        .out_2_20(data_out2_20),
        .out_2_21(data_out2_21),
        .out_2_22(data_out2_22),
        .out_2_23(data_out2_23),
        .out_2_24(data_out2_24),
        .out_3_0(data_out3_0),
        .out_3_1(data_out3_1),
        .out_3_2(data_out3_2),
        .out_3_3(data_out3_3),
        .out_3_4(data_out3_4),
        .out_3_5(data_out3_5),
        .out_3_6(data_out3_6),
        .out_3_7(data_out3_7),
        .out_3_8(data_out3_8),
        .out_3_9(data_out3_9),
        .out_3_10(data_out3_10),
        .out_3_11(data_out3_11),
        .out_3_12(data_out3_12),
        .out_3_13(data_out3_13),
        .out_3_14(data_out3_14),
        .out_3_15(data_out3_15),
        .out_3_16(data_out3_16),
        .out_3_17(data_out3_17),
        .out_3_18(data_out3_18),
        .out_3_19(data_out3_19),
        .out_3_20(data_out3_20),
        .out_3_21(data_out3_21),
        .out_3_22(data_out3_22),
        .out_3_23(data_out3_23),
        .out_3_24(data_out3_24),
        .convolution_out(conv_out_2),
        .valid_out_calc(valid_out_calc_2)
    );
    
    convolution_2_calculation 
    #(
        .WEIGHT_1("RTL_modules/conv2_weight_31.mem"),
        .WEIGHT_2("RTL_modules/conv2_weight_32.mem"),
        .WEIGHT_3("RTL_modules/conv2_weight_33.mem")
    ) conv2_calc3
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_out_buf(valid_out_buf),
        .out_1_0(data_out1_0),
        .out_1_1(data_out1_1),
        .out_1_2(data_out1_2),
        .out_1_3(data_out1_3),
        .out_1_4(data_out1_4),
        .out_1_5(data_out1_5),
        .out_1_6(data_out1_6),
        .out_1_7(data_out1_7),
        .out_1_8(data_out1_8),
        .out_1_9(data_out1_9),
        .out_1_10(data_out1_10),
        .out_1_11(data_out1_11),
        .out_1_12(data_out1_12),
        .out_1_13(data_out1_13),
        .out_1_14(data_out1_14),
        .out_1_15(data_out1_15),
        .out_1_16(data_out1_16),
        .out_1_17(data_out1_17),
        .out_1_18(data_out1_18),
        .out_1_19(data_out1_19),
        .out_1_20(data_out1_20),
        .out_1_21(data_out1_21),
        .out_1_22(data_out1_22),
        .out_1_23(data_out1_23),
        .out_1_24(data_out1_24),
        .out_2_0(data_out2_0),
        .out_2_1(data_out2_1),
        .out_2_2(data_out2_2),
        .out_2_3(data_out2_3),
        .out_2_4(data_out2_4),
        .out_2_5(data_out2_5),
        .out_2_6(data_out2_6),
        .out_2_7(data_out2_7),
        .out_2_8(data_out2_8),
        .out_2_9(data_out2_9),
        .out_2_10(data_out2_10),
        .out_2_11(data_out2_11),
        .out_2_12(data_out2_12),
        .out_2_13(data_out2_13),
        .out_2_14(data_out2_14),
        .out_2_15(data_out2_15),
        .out_2_16(data_out2_16),
        .out_2_17(data_out2_17),
        .out_2_18(data_out2_18),
        .out_2_19(data_out2_19),
        .out_2_20(data_out2_20),
        .out_2_21(data_out2_21),
        .out_2_22(data_out2_22),
        .out_2_23(data_out2_23),
        .out_2_24(data_out2_24),
        .out_3_0(data_out3_0),
        .out_3_1(data_out3_1),
        .out_3_2(data_out3_2),
        .out_3_3(data_out3_3),
        .out_3_4(data_out3_4),
        .out_3_5(data_out3_5),
        .out_3_6(data_out3_6),
        .out_3_7(data_out3_7),
        .out_3_8(data_out3_8),
        .out_3_9(data_out3_9),
        .out_3_10(data_out3_10),
        .out_3_11(data_out3_11),
        .out_3_12(data_out3_12),
        .out_3_13(data_out3_13),
        .out_3_14(data_out3_14),
        .out_3_15(data_out3_15),
        .out_3_16(data_out3_16),
        .out_3_17(data_out3_17),
        .out_3_18(data_out3_18),
        .out_3_19(data_out3_19),
        .out_3_20(data_out3_20),
        .out_3_21(data_out3_21),
        .out_3_22(data_out3_22),
        .out_3_23(data_out3_23),
        .out_3_24(data_out3_24),
        .convolution_out(conv_out_3),
        .valid_out_calc(valid_out_calc_3)
    );

    initial
    begin
        $readmemh("RTL_modules/conv2_bias.mem", bias);
    end

    assign expanded_bias[0] = (bias[0][7] == 1) ? {4'b1111, bias[0]} : {4'b0000, bias[0]};
    assign expanded_bias[1] = (bias[1][7] == 1) ? {4'b1111, bias[1]} : {4'b0000, bias[1]};
    assign expanded_bias[2] = (bias[2][7] == 1) ? {4'b1111, bias[2]} : {4'b0000, bias[2]};

    assign conv2_out1 = conv_out_1[13:1] + expanded_bias[0];
    assign conv2_out2 = conv_out_2[13:1] + expanded_bias[1];
    assign conv2_out3 = conv_out_3[13:1] + expanded_bias[2];

endmodule