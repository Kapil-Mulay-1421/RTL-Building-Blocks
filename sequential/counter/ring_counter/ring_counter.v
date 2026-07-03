module ring_counter(rst, clk, count);
    parameter N = 8; // N-bit ring counter, N > 1
    input rst, clk;
    output reg [N-1:0] count;

    initial 
        begin
            count = 0;
            count[N-1] = 1'b1;
        end

    always @(posedge clk)
        begin
            if(rst)
                begin
                    count <= 0;
                    count[N-1] <= 1'b1;
                end
            else 
                begin
                    count <= count >> 1;
                    count[N-1] <= count[0];
                end
        end
endmodule