module sequence_detector(z, x, clk, rst); // detecting sequence 1101 (overlapping)
    input x, clk, rst;
    output reg z;

    reg [1:0] state;

    initial begin state = 0; z = 0; end
    
    always @(posedge clk)
        if(rst) begin state <= 0; z <= 0; end
        else 
            case(state)
                0: begin
                    state <= x ? 1 : 0;
                    z <= 0;
                end
                1: begin
                    state <= x ? 2 : 0;
                    z <= 0;
                end
                2: begin
                    state <= x ? 2 : 3;
                    z <= 0;
                end
                3: begin
                    state <= x ? 1 : 0;
                    z <= x ? 1 : 0;
                end
                default begin
                    state <= 0;
                    z <= 0;
                end
            endcase
endmodule
