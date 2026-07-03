module rom_tb;
    reg [2:0] addr;
    reg rd, cs;
    wire [7:0] Bus;
    integer i;

    rom DUT(addr, Bus, rd, cs);

    initial begin
        addr=0;
        rd=0;
        cs=0;
        for(i=0;i<8;i=i+1)
            begin
                #2;
                addr=i;
                #2;
                rd=1; cs=1;
                #2;
                $display("Address: %d, Data: %4d", addr, Bus);
                rd=0; cs=0;
                #2;
            end


    end
endmodule