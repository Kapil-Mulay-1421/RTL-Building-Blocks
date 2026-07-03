module ring_counter_tb;
    parameter N = 8; // test for N-bit ring counter
    reg clk, rst;
    wire [N-1:0] count;
    ring_counter DUT(rst, clk, count);

    initial
        begin
            clk=0; rst = 1'b0;
            repeat(4*N)
                begin
                    #5 clk = ~clk;
                end
        end

    initial
        begin   
            $dumpfile("ring_counter.vcd");
            $dumpvars(0, ring_counter_tb);
            $monitor($time, " clk: %b, rst: %b, count: %8b", clk, rst, count);
            #(N*10+20) rst = 1'b1; // wait for a complete ring cycle and then two clock cycles
            #20 rst = 1'b0;
            #20 $finish;
        end
endmodule
