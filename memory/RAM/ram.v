module ram(Bus, address, rd, wr, cs);
    parameter ADDRESS_SIZE = 10, WORD_SIZE = 8, MEMORY_SIZE = 1024;
    input [ADDRESS_SIZE-1:0] address;
    inout tri [WORD_SIZE-1:0] Bus;
    input rd, wr, cs;
    wire [WORD_SIZE-1:0] data_out;
    wire [WORD_SIZE-1:0] data_in;

    reg [WORD_SIZE-1:0] mem [MEMORY_SIZE-1:0];

    assign Bus = (cs && rd) ? data_out : 8'hzz;
    assign data_in = (cs && wr) ? Bus : 8'hzz;

    assign data_out = mem[address];
    always @(*)
        if(wr && cs) mem[address] = data_in;

endmodule