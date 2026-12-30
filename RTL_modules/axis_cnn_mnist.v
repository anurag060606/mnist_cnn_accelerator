 module axis_cnn_mnist (
    input wire aclk, //axi clock
    input wire arst_n,//axi rst

    //for data going into cnn from dma
    //DMA master cnn slave  

    input wire [7:0] s_axis_tdata,
    input wire s_axis_tvalid,
    output wire s_axis_tready,


    //for data going out to dma from cnn
    //DMA slave CNN master

    input wire m_axis_tready,
    output wire [7:0] m_axis_tdata,
    output wire m_axis_tlast,
    output wire m_axis_tvalid

 );
    wire signed [11:0] conv1_out_1,conv1_out_2,conv1_out_3;
    wire valid_out_conv1;
    wire valid_out_relu1;

    wire signed [11:0] conv2_in_1,conv2_in_2,conv2_in_3;
    wire signed [11:0] conv2_out_1,conv2_out_2,conv2_out_3;
    wire valid_out_conv2;
    wire signed [11:0] fully_connected_in1, fully_connected_in2, fully_connected_in3;
    wire valid_out_relu2;

    wire signed [11:0] fc_data_out;
    wire fc_out_valid;

    wire [3:0] answer_cnn;
    wire comp_valid_out;

    reg[7:0] s_axis_tdata_reg;

    //lodge incoming data into a register
    always @(posedge aclk) begin
        if(!arst_n)begin
            s_axis_tdata_reg<=0;
        end else begin
            s_axis_tdata_reg<=s_axis_tdata;
        end
    end

    reg [10:0] cnt_sequencer_reg;

    //i need to know when exactly did the image start streaming into the cnn so i can start counting my clock cycles from that instant using my internal counter cnt_sequencer_reg
    //so how do i do that -> simple trick used at many places
    //take your tvalid signal, delay it with one cycle and take the & of delayed signal and original signal 

    wire s_axis_tvalid_tick;
    reg s_axis_tvalid_reg;
    always @(posedge aclk)
    begin
        if (!arst_n)
        begin
            s_axis_tvalid_reg <= 0;
        end
        else
        begin
            s_axis_tvalid_reg <= s_axis_tvalid;
        end
    end
    assign s_axis_tvalid_tick = s_axis_tvalid & ~s_axis_tvalid_reg;
    //eg: tvalid: 0000111111111
    // tvalidreg: 00000111111111
    //~tvalidreg: 11111000000000
    //&:          00001000000000 <- marks the start of tvalid going high

    always @(posedge aclk)
    begin
        if (!arst_n)
            cnt_sequencer_reg <= 0;
        else if (s_axis_tvalid_tick)
            cnt_sequencer_reg <= cnt_sequencer_reg + 1;
        else if (cnt_sequencer_reg >= 1 && cnt_sequencer_reg <= 1280)
            cnt_sequencer_reg <= cnt_sequencer_reg + 1;
        else if (cnt_sequencer_reg >= 1281)
            cnt_sequencer_reg <= 0;
    end

    //kya cnn module data lene ke liye ready hai 
    //s_axis_tready is an output wire btw
    assign s_axis_tready = !((cnt_sequencer_reg >= 784) && (cnt_sequencer_reg <= 1281));
    //the slave i.e. the CNN taking in data is only ready to receive data when it is not done ingesting all bits of the image i.e. 784 pixels or when it is has completed computing the result of past request and returned the value

    //kya data that is coming in from AXI is valid? that is answered by tvalid wire 

    wire valid_in;
    assign valid_in = (cnt_sequencer_reg >= 1) && (cnt_sequencer_reg <= 841);
    //dont confuse with tvalid wire in the slave phase of CNN 
    //in the slave phase when it's accepting data from DMA, s_axis_tvalid is a signal from DMA to the CNN which tells the CNN if the data sent by DMA is valid
    //valid_in on the other hand is signal which gates the CNN from taking data while it is processing a past request 


    wire clr;
    assign clr = (cnt_sequencer_reg != 1280);
    //this is basically a reset control for the CNN itself




    convolution_1_layer convLay1
    (
        .clk(aclk),
        .rst_n(arst_n & clr),
        .data_in(s_axis_tdata_reg),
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
        .clk(aclk),
        .rst_n(arst_n & clr),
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
        .clk(aclk),
        .rst_n(arst_n & clr),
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
        .clk(aclk),
        .rst_n(arst_n & clr),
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
        .clk(aclk),
        .rst_n(arst_n & clr),
        .valid_in(valid_out_relu2),
        .data_in1(fully_connected_in1),
        .data_in2(fully_connected_in2),
        .data_in3(fully_connected_in3),
        .data_out(fc_data_out),
        .valid_out_fc(fc_out_valid)
    );

    comparator comp(
        .clk(aclk),
        .rst_n(arst_n & clr),
        .valid_in(fc_out_valid),
        .data_in(fc_data_out),
        
        .answer(answer_cnn),
        .valid_out(comp_valid_out)
    );

    assign m_axis_tdata = {4'b0000, answer_cnn};
    assign m_axis_tvalid = comp_valid_out && (cnt_sequencer_reg == 1279);
    assign m_axis_tlast = comp_valid_out && (cnt_sequencer_reg == 1279);
    
 endmodule