`timescale 1ns / 100ps
module tff_tb;
    reg T, CLK, RST;
    wire Q;
    tff DUT(.q(Q), .t(T), .clk(CLK), .rst(RST));

    initial
        begin
            RST = 1'b0; // imp to set rst to 0 first, so that it doesn't contain x
            CLK = 1'b0;
            T = 1'b0;
            repeat(26)
                #5 CLK=~CLK;
        end
    
    initial
        begin
            $dumpfile("tff.vcd");
            $dumpvars(0, tff_tb);
            $monitor($time, " CLK: %b, T: %b, RST %b, Q: %b", CLK, T, RST, Q);
            #12.5 T = 1'b1; 
            #17.5 T = 1'b0;
            #12.5 T = 1'b1;
            #7 RST = 1'b1;
            #9 RST = 1'b0;
            #10 T = 1'b0;
            #5 T = 1'b1;
            #4 T = 1'b0;
            #1 RST = 1'b1;
            #8 RST = 1'b0;
            #10 $finish;
        end
endmodule