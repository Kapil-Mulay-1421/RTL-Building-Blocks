module mux16to1_structural(in, sel, out);
    input [15:0] in;
    input [3:0] sel;
    output out;
    wire out;

    wire [3:0] t;

    mux4to1_structural M0(in[3:0], sel[1:0], t[0]);
    mux4to1_structural M1(in[7:4], sel[1:0], t[1]);
    mux4to1_structural M2(in[11:8], sel[1:0], t[2]);
    mux4to1_structural M3(in[15:12], sel[1:0], t[3]);
    mux4to1_structural M4(t[3:0], sel[3:2], out);
endmodule