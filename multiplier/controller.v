module controller(start, data_in, eqz, ldA, ldB, clrP, ldP, decB, done, clk);
    input start, eqz, clk;
    input [15:0] data_in;
    output reg ldA, ldB, clrP, ldP, decB, done;

    reg [2:0] state;
    parameter S0=3'b000, S1=3'b001, S2=3'b010, S3=3'b011, S4=3'b100;

    always @(posedge clk)
        case (state)
            S0: if(start) state <= S1;
            S1: state <= S2;
            S2: state <= S3;
            S3: #2 if(eqz) state <= S4;
            S4: state <= S0;
            default: state <= S0;
        endcase

    always @(state)
        case (state)
            S0: begin #1 ldA=0; ldB=0; clrP=0; ldP=0; decB=0; done=0; end
            S1:  #1 ldA=1;
            S2: begin #1 ldA=0; ldB=1; clrP=1; end
            S3: begin #1 ldB=0; clrP=0; ldP=1; decB=1; end
            S4: begin #1 ldP=0; decB=0; done=1; end
            default: begin #1 ldA=0; ldB=0; clrP=0; ldP=0; decB=0; done=0; end
        endcase
endmodule