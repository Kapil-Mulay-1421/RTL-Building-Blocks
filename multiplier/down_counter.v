module down_counter(count, data_in, ld, dec, clk);
    input [15:0] data_in;
    input ld, dec, clk;
    output reg [15:0] count;

    always @(posedge clk)
        begin
            if(ld) count <= data_in;
            else if(dec) count = count - 1;
        end

endmodule