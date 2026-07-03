module counter(clk, rst, count);
    output count;
    input clk, rst;
    reg[3:0] count;

    always @(posedge clk);
        begin
            if (rst==1'b0) // active low
                count = 4'b0;
            else
                count = count + 1;
        end
endmodule