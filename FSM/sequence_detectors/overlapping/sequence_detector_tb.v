module sequence_detector_tb;
    reg x, clk, rst;
    wire z;
    sequence_detector SD(z, x, clk, rst);

    initial
        begin
            clk = 0;
            #2 rst = 1;
            x = 0;
            #4 rst = 0;
        end
    
    initial 
        begin
            $dumpfile("sd.vcd");
            $dumpvars(0, sequence_detector_tb);
            $monitor($time, " clk: %b, rst: %b, x: %b, z: %b", clk, rst, x, z);
        end

    always #5 clk = ~clk;

    initial
        begin
            #12 x = 0;
            #10 x = 1;
            #10 x = 1;
            #10 x = 0;
            #10 x = 1;
            #10 x = 1;
            #10 x = 0;
            #10 x = 1;
            #10 x = 1;
            #10 x = 0;
            #10 x = 1; rst = 1;
            #10 x = 1; rst = 0;
            #10 x = 0;
            #10 x = 1;
            #10 x = 1;
            #10 x = 1;
            #10 x = 1;
            #10 x = 1;
            #10 x = 0;
            #10 x = 1;
            #10 x = 0;
            #20 $finish;

        end
endmodule