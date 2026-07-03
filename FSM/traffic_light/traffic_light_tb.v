module traffic_light_tb;
    reg clk;
    wire [0:2] light;
    traffic_light TL(light, clk);

    initial
        begin
            clk=0;
            $dumpfile("traffic_light.vcd");
            $dumpvars(0, traffic_light_tb);
            $monitor($time, " light: %3b", light);
            repeat(20)
                #5 clk=~clk;
        end
endmodule

