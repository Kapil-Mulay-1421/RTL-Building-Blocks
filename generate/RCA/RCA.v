module RCA(x, y, cin, z, cout);
    parameter N = 16;
    input [N-1:0] x, y;
    input cin;
    output [N-1:0] z;
    output cout;

    wire [N:0] c;
    assign c[0] = cin;
    assign cout = c[N];

    genvar i;
    generate for(i=0;i<N;i=i+1)
        begin: FAs
            FA F(x[i], y[i], c[i], z[i], c[i+1]);
        end
    endgenerate
endmodule