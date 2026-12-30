module maxpool_relu #(
    parameter CONV_LINE_BUF_WIDTH=12,
    MAXPOOL_H=12,
    MAXPOOL_W=12
    
) (
    input clk, rst_n, valid_in, 
    input wire signed [CONV_LINE_BUF_WIDTH-1:0] conv_out_1, conv_out_2, conv_out_3,
    output reg [CONV_LINE_BUF_WIDTH-1:0] max_val_1, max_val_2, max_val_3, 
    output reg valid_out_relu
);
    localparam BITS = $clog2(MAXPOOL_W);

    reg signed [CONV_LINE_BUF_WIDTH-1:0] buffer1 [0:MAXPOOL_W-1];
    reg signed [CONV_LINE_BUF_WIDTH-1:0] buffer2 [0:MAXPOOL_W-1];
    reg signed [CONV_LINE_BUF_WIDTH-1:0] buffer3 [0:MAXPOOL_W-1];

    reg [BITS-1:0] pool_col_indx; //which column is being processed
    reg horizontal_pair_elem; //in horixontal comparison 2x2 matrix , am i reading the first or second pixel
    reg vertical_pair_elem;//in vertical comparison within 2x2 matrix am i reading the first or second pixel 
    integer i;
    always @(posedge clk) begin
        if(~rst_n) begin
            for(i=0;i<MAXPOOL_W;i=i+1) begin
                buffer1[i]<=0;
                buffer2[i]<=0;
                buffer3[i]<=0;
            end
            max_val_1 <=0;
            max_val_2 <= 0;
            max_val_3<=0;
            valid_out_relu<=0;
            pool_col_indx<=0;
            horizontal_pair_elem<=0;
            vertical_pair_elem<=0;
        end else begin
            if(valid_in) begin
                horizontal_pair_elem<=~horizontal_pair_elem;
                if(horizontal_pair_elem==1)begin
                    pool_col_indx<=pool_col_indx+1;
                    if(pool_col_indx==MAXPOOL_W-1) begin
                        vertical_pair_elem<=~vertical_pair_elem;
                        pool_col_indx<=0;
                    end
                end
                if(vertical_pair_elem==0) begin
                    valid_out_relu <=0;
                    //second row of the 2x2 matrix 
                    if(horizontal_pair_elem==0) begin
                        //first element of 2x2 matrix enter it in the buffer regardless;
                        buffer1[pool_col_indx] <= conv_out_1;
                        buffer2[pool_col_indx] <= conv_out_2;
                        buffer3[pool_col_indx] <= conv_out_3;
                    end else begin
                        //second element of 2x2 matrix enter if if it's greater than the first element
                        if(buffer1[pool_col_indx] < conv_out_1)
                            buffer1[pool_col_indx] <= conv_out_1;
                        if(buffer2[pool_col_indx] < conv_out_2)
                            buffer2[pool_col_indx] <= conv_out_2;
                        if(buffer3[pool_col_indx] < conv_out_3)
                            buffer3[pool_col_indx] <= conv_out_3;
                    end
                end else begin
                    //second row of the 2x2 matrix
                    if(horizontal_pair_elem==0)begin
                        valid_out_relu<=0;
                        //3rd element of the 2x2 matrix
                        if(buffer1[pool_col_indx] < conv_out_1)
                            buffer1[pool_col_indx] <= conv_out_1;
                        if(buffer2[pool_col_indx] < conv_out_2)
                            buffer2[pool_col_indx] <= conv_out_2;
                        if(buffer3[pool_col_indx] < conv_out_3)
                            buffer3[pool_col_indx] <= conv_out_3;
                    end else begin
                        //4th and last element of the 2x2 matrix here we perform relu as well and output the result fo the pooling
                        valid_out_relu<=1;
                        if(buffer1[pool_col_indx]<conv_out_1) begin
                            if(conv_out_1>0)
                                max_val_1<=conv_out_1;
                            else 
                                max_val_1<=0;
                        end else begin
                            if(buffer1[pool_col_indx]>0)
                                max_val_1<=buffer1[pool_col_indx];
                            else
                                max_val_1<=0;
                        end

                        if(buffer2[pool_col_indx]<conv_out_2) begin
                            if(conv_out_2>0)
                                max_val_2<=conv_out_2;
                            else 
                                max_val_2<=0;
                        end else begin
                            if(buffer2[pool_col_indx]>0)
                                max_val_2<=buffer2[pool_col_indx];
                            else
                                max_val_2<=0;
                        end

                        if(buffer3[pool_col_indx]<conv_out_3) begin
                            if(conv_out_3>0)
                                max_val_3<=conv_out_3;
                            else 
                                max_val_3<=0;
                        end else begin
                            if(buffer3[pool_col_indx]>0)
                                max_val_3<=buffer3[pool_col_indx];
                            else
                                max_val_3<=0;
                        end
                    end
                end
            end else begin
                ///valid_in agar false hai
                valid_out_relu<=0;
            end
        end
    end

    
endmodule