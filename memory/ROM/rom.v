module rom(address, Bus, rd, cs);
    output tri [7:0] Bus;
    input rd, cs;
    input [2:0] address;

    reg [7:0] data;

    assign Bus = (cs && rd) ? data : 8'bz;

    always @(*)
        case(address)
            0: data = 2;
            1: data = 4;
            2: data = 3;
            3: data = 8;
            4: data = 1;
            5: data = 21;
            6: data = 43;
            7: data = 62;
            default: data = 0;
        endcase
endmodule
