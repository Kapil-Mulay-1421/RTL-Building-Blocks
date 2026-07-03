module adder16(x, y, z, clk);
    input [15:0] x, y;
    output [15:0] z;
    input clk;

    assign z=x+y;

endmodule