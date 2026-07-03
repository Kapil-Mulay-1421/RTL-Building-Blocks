module multiplier_tb;
    reg [15:0] data_in;
    reg clk, start;
    wire [15:0] Y;
    datapath DP(.eqz(eqz), .ldA(ldA), .ldB(ldB), .clrP(clrP), .ldP(ldP), .decB(decB), .data_in(data_in), .Y(Y), .clk(clk));
    controller C(start, data_in, eqz, ldA, ldB, clrP, ldP, decB, done, clk);

    initial
        begin
            #2 clk=0;
            start=0;
            data_in = 16'b0;
        end
    
    always #5 clk=~clk;

    initial
        begin
            #7 data_in = 17;
            #5 start=1;
            #9 start = 0;
            #6 data_in = 7;
            #15 data_in = 0;
            #100 $finish;
        end

    initial
        begin
            $dumpfile("mul.vcd");
            $dumpvars(0, multiplier_tb);
            $monitor($time, " clk: %b, DPclk: %b, Cclk: %b, data_in %4h, start: %b, result: %d", clk, DP.clk, C.clk, data_in, start, Y);
        end
endmodule