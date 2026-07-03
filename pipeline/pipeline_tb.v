module pipeline_tb;
    reg [4:0] sr1, sr2, dr;
    reg [3:0] func;
    reg clk1, clk2;
    reg [7:0] addr;
    wire [15:0] F;
    integer i;

    pipeline DUT(F, sr1, sr2, dr, func, addr, clk1, clk2);

    initial
        begin
            for(i=0;i<32;i=i+1)
                DUT.reg_bank[i] = i;
        end

    initial 
        begin
            clk1=0;clk2=0;
            repeat(15)
                begin
                    #5 clk1=1; #5 clk1=0;
                    #5 clk2=1; #5 clk2=0;
                end
        end

    initial
        begin
            #3 sr1=3; sr2=5; dr=10; func=0; addr=125; // ADD
            #20 sr1=3; sr2=8; dr=12; func=2; addr=126; // MUL
            #20 sr1=10; sr2=5; dr=14; func=1; addr=128; // SUB
            #20 sr1=7; sr2=3; dr=13; func=11; addr=127; // SLA
            #20 sr1=10; sr2=5; dr=15; func=1; addr=129; // SUB
            #20 sr1=12; sr2=13; dr=16; func=0; addr=130; // ADD

            #60 for(i=125;i<131;i=i+1)
                    $display("Mem[%3d]: %5d", i, DUT.mem[i]);
        end    

    initial
        begin
            $dumpfile("pipeline.vcd");
            $dumpvars(0, pipeline_tb);
            $monitor($time, " F: %5d", F);
        end

endmodule