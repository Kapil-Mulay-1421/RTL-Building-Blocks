module ram_tb;
    parameter ADDRESS_SIZE = 10, WORD_SIZE = 8, MEMORY_SIZE = 1024;
    reg [ADDRESS_SIZE-1:0] addr;
    reg [WORD_SIZE-1:0] data_drive;
    tri [WORD_SIZE-1:0] Bus;
    reg rd, wr, cs;
    integer i, seed;

    assign Bus = (cs && wr) ? data_drive : 8'bz;
    ram DUT(Bus, addr, rd, wr, cs);

    initial seed = 21;

    initial begin
        $dumpfile("ram.vcd");
        $dumpvars(0, ram_tb);
            rd=0; wr=0; cs=0;
            for(i=0;i<MEMORY_SIZE;i=i+1)
                begin
                    addr=i;
                    data_drive = 17*i%256; // always less than 256 => can be stored in 1 byte
                    rd=0;cs=1; wr=1;
                    #2 cs=0; wr=0;
                    #1;
                end
            repeat(25)
                begin
                    data_drive = 8'bz;
                    #2 addr = $random(seed)%1024;
                    wr=0;cs=1;rd=1;
                    #2;
                    $display("Address: %5d, Data: %4d", addr, Bus);
                    cs=0; rd=0;
                    #1;
                end
    end
endmodule