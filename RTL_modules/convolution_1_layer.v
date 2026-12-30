module convolution_1_layer (
    input wire clk, rst_n, valid_in, 
    input wire [7:0] data_in,
    output wire [11:0] conv_out_1, conv_out_2, conv_out_3,
    output wire valid_out_conv1
);
    
    wire valid_out_buf;
    wire [7:0] out_0, out_1, out_2, out_3, out_4,
                out_5, out_6, out_7, out_8, out_9,
                out_10, out_11, out_12, out_13, out_14,
                out_15, out_16, out_17, out_18, out_19,
                out_20, out_21, out_22, out_23, out_24;
    
    convolution_1_buffer conv1_buffer(
        .clk(clk),
        .rst_n(rst_n), 
        .d_in(data_in), 
        .valid_in(valid_in),

        .out_0(out_0),
        .out_1(out_1),
        .out_2(out_2),
        .out_3(out_3),
        .out_4(out_4),
        .out_5(out_5),
        .out_6(out_6),
        .out_7(out_7),
        .out_8(out_8),
        .out_9(out_9),
        .out_10(out_10),
        .out_11(out_11),
        .out_12(out_12),
        .out_13(out_13),
        .out_14(out_14),
        .out_15(out_15),
        .out_16(out_16),
        .out_17(out_17),
        .out_18(out_18),
        .out_19(out_19),
        .out_20(out_20),
        .out_21(out_21),
        .out_22(out_22),
        .out_23(out_23),
        .out_24(out_24),
        .valid_out(valid_out_buf)
    );

    convolution_1_calculation convolution1_calc(
        .clk(clk), 
        .rst_n(rst_n),
        .valid_out_buf(valid_out_buf), 
        .out_0(out_0),
        .out_1(out_1),
        .out_2(out_2),
        .out_3(out_3),
        .out_4(out_4),
        .out_5(out_5),
        .out_6(out_6),
        .out_7(out_7),
        .out_8(out_8),
        .out_9(out_9),
        .out_10(out_10),
        .out_11(out_11),
        .out_12(out_12),
        .out_13(out_13),
        .out_14(out_14),
        .out_15(out_15),
        .out_16(out_16),
        .out_17(out_17),
        .out_18(out_18),
        .out_19(out_19),
        .out_20(out_20),
        .out_21(out_21),
        .out_22(out_22),
        .out_23(out_23),
        .out_24(out_24),

        .convolution_1_out(conv_out_1), 
        .convolution_2_out(conv_out_2),
        .convolution_3_out(conv_out_3), 
        .valid_out_calc(valid_out_conv1)

    );

endmodule