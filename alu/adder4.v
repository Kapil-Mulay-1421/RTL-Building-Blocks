module adder4(x, y, cin, z, cout);
    input [3:0] x, y;
    input cin;
    output [3:0] z;
    output cout;

    // using 4 full adders:
    wire [2:0] c;
    full_adder FA1(x[0], y[0], cin, z[0], c[0]);
    full_adder FA2(x[1], y[1], c[0], z[1], c[1]);
    full_adder FA3(x[2], y[2], c[1], z[2], c[2]);
    full_adder FA4(x[3], y[3], c[2], z[3], cout);

endmodule