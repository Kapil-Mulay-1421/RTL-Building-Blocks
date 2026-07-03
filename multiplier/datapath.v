module datapath(eqz, ldA, ldB, clrP, ldP, decB, data_in, Y, clk);
    output [15:0] Y;
    output eqz;
    input ldA, ldB, clrP, ldP, decB, clk;
    input [15:0] data_in;

    wire [15:0] X;
    wire [15:0] Z;
    wire [15:0] count;
    wire clrA;
    assign clrA = 1'b0;

    pipo A(X, data_in, ldA, clrA, clk);
    pipo P(Y, Z, ldP, clrP, clk);
    down_counter B(count, data_in, ldB, decB, clk);
    adder16 ADD(X, Y, Z, clk);
    zero_comparator zcomp(count, eqz, clk);
endmodule