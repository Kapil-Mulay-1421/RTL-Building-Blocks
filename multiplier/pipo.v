module pipo(data_out, data_in, ld, clr, clk);
    input [15:0] data_in;
    input ld, clr, clk;
    output reg [15:0] data_out;

    initial data_out = 0;
    always @(posedge clk)
        begin
            if(clr)
                data_out <= 16'b0;
            else if(ld)
                data_out <= data_in;
        end
endmodule
