module adder4_lookahead(x, y, cin, z, cout);
    input [3:0] x, y;
    input cin;
    output [3:0] z;
    output cout;

    // using 4 full adders, but pre-computing carries:
    wire c1, c2, c3;
    wire [3:0] g;
    wire [3:0] p;
    
    and G1(g[0], x[0], y[0]);
    and G2(g[1], x[1], y[1]);
    and G3(g[2], x[2], y[2]);
    and G4(g[3], x[3], y[3]);

    or G5(p[0], x[0], y[0]);
    or G6(p[1], x[1], y[1]);
    or G7(p[2], x[2], y[2]);
    or G8(p[3], x[3], y[3]);

    // computing carries
    wire t1, t2, t3, t4, t5, t6, t7, t8, t9, t10;
    and G9(t1, cin, p[0]);

    and G10(t2, g[0], p[1]);
    and G11(t3, cin, p[0], p[1]);

    and G12(t4, g[1], p[2]);
    and G13(t5, g[0], p[1], p[2]);
    and G14(t6, cin, p[0], p[1], p[2]);

    and G15(t7, g[2], p[3]);
    and G16(t8, g[1], p[2], p[3]);
    and G17(t9, g[0], p[1], p[2], p[3]);
    and G18(t10, cin, p[0], p[1], p[2], p[3]);

    or G19(c1, g[0], t1);
    or G20(c2, g[1], t2, t3);
    or G21(c3, g[2], t4, t5, t6);
    or G22(cout, g[3], t7, t8, t9, t10);

    xor G23(z[0], x[0], y[0], cin);
    xor G24(z[1], x[1], y[1], c1);
    xor G25(z[2], x[2], y[2], c2);
    xor G26(z[3], x[3], y[3], c3);

endmodule