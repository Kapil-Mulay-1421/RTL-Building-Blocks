module mux4to1_structural(in, sel, out);
    input [3:0] in;
    input [1:0] sel;
    output out;

    wire [1:0] t;

    mux2to1_structural M0(in[1:0], sel[0], t[0]);
    mux2to1_structural M1(in[3:2], sel[0], t[1]);

    mux2to1_structural M2(t[1:0], sel[1], out);
endmodule