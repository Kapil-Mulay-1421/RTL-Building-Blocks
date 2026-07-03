module priority_encoder_tb;
    reg [7:0] in;
    wire [2:0] out;
    wire i0, i1, i2, i3, i4, i5, i6, i7;
    assign i0 = in[0];
    assign i1 = in[1];
    assign i2 = in[2];
    assign i3 = in[3];
    assign i4 = in[4];
    assign i5 = in[5];
    assign i6 = in[6];
    assign i7 = in[7];

    priority_encoder PE(in, out);

    initial
        begin
            $dumpfile("pe.vcd");
            $dumpvars(0, priority_encoder_tb);
            $monitor($time, " 0: %b, 1: %b, 2: %b, 3: %b, 4: %b, 5: %b, 6: %b, 7: %b, out: %h", in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7], out);
            #5 in = 49;
            #5 in = 62;
            #5 in = 72;
            #5 in = 64;
            #5 in = 44;
            #5 in = 96;
            #5 in = 128;
            #5 in = 80;
            #5 $finish;
        end
endmodule