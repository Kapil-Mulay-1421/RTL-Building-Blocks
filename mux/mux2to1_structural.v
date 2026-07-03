module mux2to1_structural(in, sel, out);
    input [1:0] in;
    input sel;
    output out;

    wire t0, t1, t2;

    not G0(t0, sel);
    and G1(t1, in[0], t0);
    and G2(t2, in[1], sel);
    or G3(out, t1, t2);
endmodule