module convolution_2_buffer #(
    parameter WIDTH=12,
                HEIGHT=12,
                BITS=12
) (
    input clk, 
    input rst_n,
    input [BITS-1:0]d_in,
    input valid_in,
    
    output reg [BITS-1:0] out_0, out_1, out_2, out_3, out_4,
                        out_5, out_6, out_7, out_8, out_9,
                        out_10, out_11, out_12, out_13, out_14,
                        out_15, out_16, out_17, out_18, out_19,
                        out_20, out_21, out_22, out_23, out_24,
    output reg valid_out

);

    localparam KERNEL_DIM=5;
    reg [BITS-1:0] buffer [0:WIDTH*KERNEL_DIM -1];
    integer i;
    reg [$clog2(WIDTH*KERNEL_DIM)-1:0] buffer_write_pointer;
    reg buffer_filled;
    reg [4:0] w_idx, h_idx;
    reg [2:0] buf_flag;

    wire [7:0]out_0_dbg=buffer[0];
    wire [7:0]out_1_dbg=buffer[1];
    wire [7:0]out_2_dbg=buffer[2];


    always @(posedge clk)begin
        if(!rst_n)begin
            buffer_write_pointer <= 0;
            w_idx <= 0;
            h_idx <= 0;
            buf_flag<=1'b0;
            buffer_filled<=1'b0;
            valid_out<=1'b0;
            out_0 <= 0;
            out_1 <= 0;
            out_2 <= 0;
            out_3 <= 0;
            out_4 <= 0;

            out_5 <= 0;
            out_6 <= 0;
            out_7 <= 0;
            out_8 <= 0;
            out_9 <= 0;

            out_10 <= 0;
            out_11 <= 0;
            out_12 <= 0;
            out_13 <= 0;
            out_14 <= 0;

            out_15 <= 0;
            out_16 <= 0;
            out_17 <= 0;
            out_18 <= 0;
            out_19 <= 0;

            out_20 <= 0;
            out_21 <= 0;
            out_22 <= 0;
            out_23 <= 0;
            out_24 <= 0;

            for(i=0; i<=WIDTH*KERNEL_DIM-1;i=i+1)begin
                buffer[i] <= 0;
            end
        end else begin

            if(valid_in)begin
                buffer[buffer_write_pointer] <= d_in;

                if(buffer_write_pointer == WIDTH*KERNEL_DIM-1)begin
                    buffer_write_pointer <= 0;
                end else begin
                    buffer_write_pointer <= buffer_write_pointer + 1;
                end
            

                if(!buffer_filled)begin
                    if(buffer_write_pointer==WIDTH*KERNEL_DIM -1)begin
                        buffer_filled <= 1'b1;
                    end
                end else begin
                    //if the buffer is filled then we can start extracting 5*5 matrix
                    w_idx <= w_idx+1'b1;

                    if(w_idx == WIDTH -KERNEL_DIM+1)begin
                        valid_out <= 1'b0;
                    end else if(w_idx == WIDTH-1)begin
                        buf_flag <= buf_flag+1'b1; //move to the next row and track the oldest row using bufflag;
                        if(buf_flag==KERNEL_DIM-1)begin
                            buf_flag<=0;
                        end
                        w_idx<=0;

                        if(h_idx==HEIGHT-KERNEL_DIM)begin
                            //completed parsing the image
                            h_idx<=0;
                            buffer_filled<=1'b0;
                        end
                        h_idx<=h_idx+1'b1;
                    end else if(w_idx==0) begin
                        valid_out <=1'b1;
                    end

                    if(buf_flag==3'd0)
                    begin
                        out_0 <= buffer[w_idx];
                        out_1 <= buffer[w_idx + 1];
                        out_2 <= buffer[w_idx + 2];
                        out_3 <= buffer[w_idx + 3];
                        out_4 <= buffer[w_idx + 4];

                        out_5 <= buffer[w_idx + WIDTH];
                        out_6 <= buffer[w_idx + 1 + WIDTH];
                        out_7 <= buffer[w_idx + 2 + WIDTH];
                        out_8 <= buffer[w_idx + 3 + WIDTH];
                        out_9 <= buffer[w_idx + 4 + WIDTH];

                        out_10 <= buffer[w_idx + WIDTH * 2];
                        out_11 <= buffer[w_idx + 1 + WIDTH * 2];
                        out_12 <= buffer[w_idx + 2 + WIDTH * 2];
                        out_13 <= buffer[w_idx + 3 + WIDTH * 2];
                        out_14 <= buffer[w_idx + 4 + WIDTH * 2];

                        out_15 <= buffer[w_idx + WIDTH * 3];
                        out_16 <= buffer[w_idx + 1 + WIDTH * 3];
                        out_17 <= buffer[w_idx + 2 + WIDTH * 3];
                        out_18 <= buffer[w_idx + 3 + WIDTH * 3];
                        out_19 <= buffer[w_idx + 4 + WIDTH * 3];

                        out_20 <= buffer[w_idx + WIDTH * 4];
                        out_21 <= buffer[w_idx + 1 + WIDTH * 4];
                        out_22 <= buffer[w_idx + 2 + WIDTH * 4];
                        out_23 <= buffer[w_idx + 3 + WIDTH * 4];
                        out_24 <= buffer[w_idx + 4 + WIDTH * 4];
                    end
                    else if (buf_flag==3'd1)
                    begin
                        out_0 <= buffer[w_idx + WIDTH];
                        out_1 <= buffer[w_idx + 1 + WIDTH];
                        out_2 <= buffer[w_idx + 2 + WIDTH];
                        out_3 <= buffer[w_idx + 3 + WIDTH];
                        out_4 <= buffer[w_idx + 4 + WIDTH];
                        out_5 <= buffer[w_idx + WIDTH * 2];
                        out_6 <= buffer[w_idx + 1 + WIDTH * 2];
                        out_7 <= buffer[w_idx + 2 + WIDTH * 2];
                        out_8 <= buffer[w_idx + 3 + WIDTH * 2];
                        out_9 <= buffer[w_idx + 4 + WIDTH * 2];
                        out_10 <= buffer[w_idx + WIDTH * 3];
                        out_11 <= buffer[w_idx + 1 + WIDTH * 3];
                        out_12 <= buffer[w_idx + 2 + WIDTH * 3];
                        out_13 <= buffer[w_idx + 3 + WIDTH * 3];
                        out_14 <= buffer[w_idx + 4 + WIDTH * 3];
                        out_15 <= buffer[w_idx + WIDTH * 4];
                        out_16 <= buffer[w_idx + 1 + WIDTH * 4];
                        out_17 <= buffer[w_idx + 2 + WIDTH * 4];
                        out_18 <= buffer[w_idx + 3 + WIDTH * 4];
                        out_19 <= buffer[w_idx + 4 + WIDTH * 4];
                        out_20 <= buffer[w_idx];
                        out_21 <= buffer[w_idx + 1];
                        out_22 <= buffer[w_idx + 2];
                        out_23 <= buffer[w_idx + 3];
                        out_24 <= buffer[w_idx + 4];
                    end
                    else if(buf_flag==3'd2)
                    begin
                        out_0 <= buffer[w_idx + WIDTH * 2];
                        out_1 <= buffer[w_idx + 1 + WIDTH * 2];
                        out_2 <= buffer[w_idx + 2 + WIDTH * 2];
                        out_3 <= buffer[w_idx + 3 + WIDTH * 2];
                        out_4 <= buffer[w_idx + 4 + WIDTH * 2];
                        out_5 <= buffer[w_idx + WIDTH * 3];
                        out_6 <= buffer[w_idx + 1 + WIDTH * 3];
                        out_7 <= buffer[w_idx + 2 + WIDTH * 3];
                        out_8 <= buffer[w_idx + 3 + WIDTH * 3];
                        out_9 <= buffer[w_idx + 4 + WIDTH * 3];
                        out_10 <= buffer[w_idx + WIDTH * 4];
                        out_11 <= buffer[w_idx + 1 + WIDTH * 4];
                        out_12 <= buffer[w_idx + 2 + WIDTH * 4];
                        out_13 <= buffer[w_idx + 3 + WIDTH * 4];
                        out_14 <= buffer[w_idx + 4 + WIDTH * 4];
                        out_15 <= buffer[w_idx];
                        out_16 <= buffer[w_idx + 1];
                        out_17 <= buffer[w_idx + 2];
                        out_18 <= buffer[w_idx + 3];
                        out_19 <= buffer[w_idx + 4];
                        out_20 <= buffer[w_idx + WIDTH];
                        out_21 <= buffer[w_idx + 1 + WIDTH];
                        out_22 <= buffer[w_idx + 2 + WIDTH];
                        out_23 <= buffer[w_idx + 3 + WIDTH];
                        out_24 <= buffer[w_idx + 4 + WIDTH];
                    end
                    else if (buf_flag==3'd3)
                    begin
                        out_0 <= buffer[w_idx + WIDTH * 3];
                        out_1 <= buffer[w_idx + 1 + WIDTH * 3];
                        out_2 <= buffer[w_idx + 2 + WIDTH * 3];
                        out_3 <= buffer[w_idx + 3 + WIDTH * 3];
                        out_4 <= buffer[w_idx + 4 + WIDTH * 3];
                        out_5 <= buffer[w_idx + WIDTH * 4];
                        out_6 <= buffer[w_idx + 1 + WIDTH * 4];
                        out_7 <= buffer[w_idx + 2 + WIDTH * 4];
                        out_8 <= buffer[w_idx + 3 + WIDTH * 4];
                        out_9 <= buffer[w_idx + 4 + WIDTH * 4];
                        out_10 <= buffer[w_idx];
                        out_11 <= buffer[w_idx + 1];
                        out_12 <= buffer[w_idx + 2];
                        out_13 <= buffer[w_idx + 3];
                        out_14 <= buffer[w_idx + 4];
                        out_15 <= buffer[w_idx + WIDTH];
                        out_16 <= buffer[w_idx + 1 + WIDTH];
                        out_17 <= buffer[w_idx + 2 + WIDTH];
                        out_18 <= buffer[w_idx + 3 + WIDTH];
                        out_19 <= buffer[w_idx + 4 + WIDTH];
                        out_20 <= buffer[w_idx + WIDTH * 2];
                        out_21 <= buffer[w_idx + 1 + WIDTH * 2];
                        out_22 <= buffer[w_idx + 2 + WIDTH * 2];
                        out_23 <= buffer[w_idx + 3 + WIDTH * 2];
                        out_24 <= buffer[w_idx + 4 + WIDTH * 2];
                    end
                    else if(buf_flag==3'd4)
                    begin
                        out_0 <= buffer[w_idx + WIDTH * 4];
                        out_1 <= buffer[w_idx + 1 + WIDTH * 4];
                        out_2 <= buffer[w_idx + 2 + WIDTH * 4];
                        out_3 <= buffer[w_idx + 3 + WIDTH * 4];
                        out_4 <= buffer[w_idx + 4 + WIDTH * 4];
                        out_5 <= buffer[w_idx];
                        out_6 <= buffer[w_idx + 1];
                        out_7 <= buffer[w_idx + 2];
                        out_8 <= buffer[w_idx + 3];
                        out_9 <= buffer[w_idx + 4];
                        out_10 <= buffer[w_idx + WIDTH];
                        out_11 <= buffer[w_idx + 1 + WIDTH];
                        out_12 <= buffer[w_idx + 2 + WIDTH];
                        out_13 <= buffer[w_idx + 3 + WIDTH];
                        out_14 <= buffer[w_idx + 4 + WIDTH];
                        out_15 <= buffer[w_idx + WIDTH * 2];
                        out_16 <= buffer[w_idx + 1 + WIDTH * 2];
                        out_17 <= buffer[w_idx + 2 + WIDTH * 2];
                        out_18 <= buffer[w_idx + 3 + WIDTH * 2];
                        out_19 <= buffer[w_idx + 4 + WIDTH * 2];
                        out_20 <= buffer[w_idx + WIDTH * 3];
                        out_21 <= buffer[w_idx + 1 + WIDTH * 3];
                        out_22 <= buffer[w_idx + 2 + WIDTH * 3];
                        out_23 <= buffer[w_idx + 3 + WIDTH * 3];
                        out_24 <= buffer[w_idx + 4 + WIDTH * 3];
                    end
                end
            end
        end
    end
endmodule