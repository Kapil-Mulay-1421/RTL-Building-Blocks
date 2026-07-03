module alu(x, y, z, sign, zero, carry, parity, overflow);
    input [15:0] x, y;
    output [15:0] z;
    output sign, zero, carry, parity, overflow;

    // behaviour:
    // assign {carry, z} = x+y;

    // structurally: 
    wire c[2:0];
    // adder4 A1(x[3:0], y[3:0], 1'b0, z[3:0], c[0]);
    // adder4 A2(x[7:4], y[7:4], c[0], z[7:4], c[1]);
    // adder4 A3(x[11:8], y[11:8], c[1], z[11:8], c[2]);
    // adder4 A4(x[15:12], y[15:12], c[2], z[15:12], carry);

    adder4_lookahead A1(x[3:0], y[3:0], 1'b0, z[3:0], c[0]);
    adder4_lookahead A2(x[7:4], y[7:4], c[0], z[7:4], c[1]);
    adder4_lookahead A3(x[11:8], y[11:8], c[1], z[11:8], c[2]);
    adder4_lookahead A4(x[15:12], y[15:12], c[2], z[15:12], carry);

    assign sign = z[15];
    assign zero = ~|z;
    assign parity = ~^z;
    assign overflow = (x[15]&y[15]&!z[15])|(~x[15]&~y[15]&z[15]);

endmodule