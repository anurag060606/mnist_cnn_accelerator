module tb_single_image_classification_direct (
);

    reg clk,rst_n;
    wire valid_in;
    
    reg [7:0] data_in;

    wire [11:0] conv1_out_1,conv1_out_2,conv1_out_3;
    wire valid_out_conv1;
    wire valid_out_relu1;

    wire [11:0] conv2_in_1,conv2_in_2,conv2_in_3;
    wire [11:0] conv2_out_1,conv2_out_2,conv2_out_3;
    wire valid_out_conv2;
    wire [11:0] fully_connected_in1, fully_connected_in2, fully_connected_in3;
    wire valid_out_relu2;

    wire[11:0] fc_data_out;
    wire fc_out_valid;

    wire [3:0] answer_cnn;
    wire comp_valid_out;


    convolution_1_layer convLay1
    (
        .clk(clk),
        .rst_n(rst_n),
        .data_in(data_in),
        .valid_in(valid_in),

        .conv_out_1(conv1_out_1),
        .conv_out_2(conv1_out_2),
        .conv_out_3(conv1_out_3),
        .valid_out_conv1(valid_out_conv1)
    );

    maxpool_relu 
    #(
        .CONV_LINE_BUF_WIDTH(12),
        .MAXPOOL_H(12),
        .MAXPOOL_W(12)
    ) maxPool1
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_out_conv1),
        .conv_out_1(conv1_out_1),
        .conv_out_2(conv1_out_2),
        .conv_out_3(conv1_out_3),

        .max_val_1(conv2_in_1),
        .max_val_2(conv2_in_2),
        .max_val_3(conv2_in_3),
        .valid_out_relu(valid_out_relu1)
    );

    convolution_2_layer convLay2(
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_out_relu1),
        .max_value_1(conv2_in_1),
        .max_value_2(conv2_in_2),
        .max_value_3(conv2_in_3),

        .conv2_out1(conv2_out_1),
        .conv2_out2(conv2_out_2),
        .conv2_out3(conv2_out_3),
        .valid_out_conv2(valid_out_conv2)
    );

    maxpool_relu 
    #(
        .CONV_LINE_BUF_WIDTH(12),
        .MAXPOOL_H(4),
        .MAXPOOL_W(4)
    ) maxPool2
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_out_conv2),
        .conv_out_1(conv2_out_1),
        .conv_out_2(conv2_out_2),
        .conv_out_3(conv2_out_3),

        .max_val_1(fully_connected_in1),
        .max_val_2(fully_connected_in2),
        .max_val_3(fully_connected_in3),
        .valid_out_relu(valid_out_relu2)
    );

    fully_connected_layer 
    #(
        .NUM_INPUT(48),
        .NUM_OUTPUT(10),
        .BITS(8)
    ) fc
    (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_out_relu2),
        .data_in1(fully_connected_in1),
        .data_in2(fully_connected_in2),
        .data_in3(fully_connected_in3),
        .data_out(fc_data_out),
        .valid_out_fc(fc_out_valid)
    );

    comparator comp(
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(fc_out_valid),
        .data_in(fc_data_out),
        
        .answer(answer_cnn),
        .valid_out(comp_valid_out)
    );

    always #5 clk=~clk;

    reg [7:0] pixels [0:783];
    reg [9:0] pixel_indx;

    initial
    begin
        $readmemh("input_vectors/3_0.txt", pixels);
        clk <=1'b0;
        rst_n<=1'b1;
        #3
        rst_n<=1'b0;
        #3
        rst_n<=1'b1;
    end

    always @(posedge clk)
    begin
        if(~rst_n)
        begin
            pixel_indx<=0;
        end else begin
            if(pixel_indx <= 10'd783)
                pixel_indx<=pixel_indx+1;
            data_in<=pixels[pixel_indx];
        end
    end
    assign valid_in = (pixel_indx >= 10'd1);


    always @(posedge comp_valid_out) begin
        $display("Prediction = %0d", answer_cnn);
        $finish;
    end

    initial begin
        $dumpfile("simulations/sim_single_image_classification_direct.vcd");     // dumps into "wave1.vcd"
        $dumpvars(0);                // default "dump.vcd"
    end

endmodule

//cd rtl_mods
//iverilog -o cnn_verif_single_in *.v testbenches/top.v
//vvp cnn_verif_single_in
