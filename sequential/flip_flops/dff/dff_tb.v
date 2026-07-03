`timescale 1ns / 1ps
module dff_tb;
    reg D, CLK, CLR, PRE;
    wire Q, QBAR;
    dff DUT(Q, QBAR, D, CLR, PRE, CLK);

    initial
        begin
            CLK = 1'b0;
            D = 1'b0;
            CLR = 1'b1;
            PRE = 1'b1;
            repeat(26)
                #5 CLK=~CLK;
        end
    
    initial
        begin
            $dumpfile("dff.vcd");
            $dumpvars(0, dff_tb);
            $monitor($time, " CLK: %b, D: %b, CLR %b, PRE: %b, Q: %b, QBAR: %b", CLK, D, CLR, PRE, Q, QBAR);
            #12.5 D = 1'b1; 
            #15 D = 1'b0;
            #12.5 PRE = 1'b0;
            #7.5 PRE = 1'b1;
            #11.5 D = 1'b1;
            #13.5 CLR = 1'b0;
            #5.5 D = 1'b0;
            #4 CLR = 1'b1;
            #5.5 CLR = 1'b0;
            #8 CLR = 1'b1;
            #1.5 D = 1'b1;
            #28.5 PRE = 1'b0;
            #10 $finish;
        end
endmodule