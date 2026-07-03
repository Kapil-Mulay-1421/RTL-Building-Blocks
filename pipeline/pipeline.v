module pipeline(F, sr1, sr2, dr, func, addr, clk1, clk2);
    input [4:0] sr1, sr2, dr;
    input [3:0] func;
    input clk1, clk2;
    input [7:0] addr;
    output [15:0] F;

    reg [4:0] L12_dr, L23_dr;
    reg [3:0] L12_func;
    reg [7:0] L12_addr, L23_addr, L34_addr;
    reg [15:0] reg_bank [0:31];
    reg [15:0] mem [0:255];

    reg [15:0] L12_A, L12_B, L23_Z, L34_Z;
    
    assign F = mem[L34_addr];

    always @(posedge clk1)
        begin
            L12_A <= reg_bank[sr1];
            L12_B <= reg_bank[sr2];
            L12_dr <= dr;
            L12_func <= func;
            L12_addr <= addr;
        end

    always @(posedge clk2)
        begin
            #2
            L23_Z <= (L12_func==0) ? L12_A+L12_B :
                    (L12_func==1) ?  L12_A-L12_B :
                    (L12_func==2) ?  L12_A*L12_B:
                    (L12_func==3) ?  L12_A :
                    (L12_func==4) ?  L12_B:
                    (L12_func==5) ?  L12_A & L12_B :
                    (L12_func==6) ?  L12_A | L12_B:
                    (L12_func==7) ?  L12_A ^ L12_B :
                    (L12_func==8) ?  -L12_A:
                    (L12_func==9) ?  -L12_B :
                    (L12_func==10) ?  L12_A>>1:
                    (L12_func==11) ?  L12_A<<1 :
                    16'hxxxx;
            L23_dr <= L12_dr;
            L23_addr <= L12_addr;
        end

    always @(posedge clk1)
        begin
            reg_bank[L23_dr] <= L23_Z;
            L34_Z <= L23_Z;
            L34_addr <= L23_addr;            
        end

    always @(posedge clk2)
        mem[L34_addr] <= L34_Z;

endmodule
