module muxtest;
    reg[15:0] A;
    reg[3:0] S;
    wire F;

    mux16to1_structural M(.in(A), .sel(S), .out(F));

    initial begin
        $dumpfile("mux16to1_structural.vcd");
        $dumpvars(0, muxtest);
        $monitor($time, " A=%h, S=%h, F=%h", A, S, F);
        #5 A=16'hA6FC; S=4'h0;
        #5 S=4'h1;
        #5 S=4'h7;
        #5 S=4'hD;
        #5 S=4'hE;
        #5 $finish;
    end
endmodule