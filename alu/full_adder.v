module full_adder(x, y, cin, z, cout);
    input x, y, cin;
    output z, cout;

    wire t1, t2, t3;
    xor G1(t1, x, y);
    xor G2(z, t1, cin);
    and G3(t2, t1, cin);
    and G4(t3, x, y);
    or G5(cout, t2, t3);

endmodule