module RCAtest;
    parameter N = 16;
    reg [N-1:0] X, Y;
    reg CIN;
    wire[N-1:0] Z;
    wire COUT;
    RCA DUT(.x(X), .y(Y), .z(Z), .cin(CIN), .cout(COUT));

    initial
        begin
            $dumpfile("rca.vcd");
            $dumpvars(0, RCAtest);
            $monitor($time, " X: %h, Y: %h, Z: %h, cin: %b, cout: %b", X, Y, Z, CIN, COUT);
            #5 X=16'h8fff; Y=16'h8000; CIN=0;
            #5 X=16'hfffe; Y=16'h0002; CIN=1;
            #5 X=16'haaaa; Y=16'h5555; CIN=1;
            #5 $finish;
        end
endmodule
