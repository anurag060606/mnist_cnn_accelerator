module comparator(
    input wire clk, 
    input wire rst_n, 
    input wire valid_in, 
    input wire [11:0] data_in,
    output reg [3:0] answer,
    output reg valid_out
    
);

    reg signed [11:0] buffer [9:0];
    reg signed [11:0] maxVal;
    reg signed [11:0] comp11, comp12, comp13, comp14,comp15,comp21, comp22, comp23, comp31, comp32;

    reg [3:0] buffer_pointer;
    reg buffer_filled;
    reg [2:0] count_5;
    
    integer i;
    always @(posedge clk)
    begin
        if(~rst_n)
        begin
            valid_out<=0;
            buffer_pointer<=0;
            buffer_filled<=0;
            answer<=0;
            count_5<=0;
            comp11<=0;
            comp12<=0;
            comp13<=0;
            comp14<=0;
            comp15<=0;
            comp21<=0;
            comp22<=0;
            comp23<=0;
            comp31<=0;
            comp32<=0;

            maxVal<=0;

            for(i=0;i<10;i=i+1)
            begin
                buffer[i]<=0;
            end
        end
        else
        begin
            if(valid_in)
            begin
                buffer[buffer_pointer]<=data_in;
                buffer_pointer<=buffer_pointer+1;
                if(buffer_pointer==9)
                begin
                    buffer_filled<=1;
                end
            end
            else
            begin
                if(buffer_filled==1)
                begin
                    count_5<=count_5+1'b1;
                    if(count_5==3'd5)
                    begin
                        valid_out<=1'b1;
                    end else begin
                        valid_out<=1'b0;
                    end

                    comp11 <= (buffer[0] >= buffer[1]) ? buffer[0] : buffer[1];
                    comp12 <= (buffer[2] >= buffer[3]) ? buffer[2] : buffer[3];
                    comp13 <= (buffer[4] >= buffer[5]) ? buffer[4] : buffer[5];
                    comp14 <= (buffer[6] >= buffer[7]) ? buffer[6] : buffer[7];
                    comp15 <= (buffer[8] >= buffer[9]) ? buffer[8] : buffer[9];

                    comp21 <= (comp11 >= comp12) ? comp11 : comp12;
                    comp22 <= (comp13 >= comp14) ? comp13 : comp14;
                    comp23 <= comp15;

                    comp31 <= (comp21 >= comp22) ? comp21 : comp22;
                    comp32 <= comp23;

                    maxVal <= (comp31 >= comp32) ? comp31 : comp32;

                    if (maxVal == buffer[0])
                        answer <= 4'd0;
                    else if(maxVal == buffer[1])
                        answer <= 4'd1;
                    else if(maxVal == buffer[2])
                        answer <= 4'd2;
                    else if(maxVal == buffer[3])
                        answer <= 4'd3;
                    else if(maxVal == buffer[4])
                        answer <= 4'd4;
                    else if(maxVal == buffer[5])
                        answer <= 4'd5;
                    else if(maxVal == buffer[6])
                        answer <= 4'd6;
                    else if(maxVal == buffer[7])
                        answer <= 4'd7;
                    else if(maxVal == buffer[8])
                        answer <= 4'd8;
                    else if(maxVal == buffer[9])
                        answer <= 4'd9;

                end
            end
        end
    end
endmodule
