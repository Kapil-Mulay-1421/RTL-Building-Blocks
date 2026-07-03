module traffic_light(light, clk);
    input clk;
    output [0:2] light; // 100 => Red, 010 => Yellow, 001 => Green

    reg [1:0] state; // 00 => Red state, 01 => Green state, 10 => Yellow state

    initial state = 0;

    always @(posedge clk)
        case(state)
            0: state <= 1;
            1: state <= 2;
            2: state <= 0;
            default state <= 0;
        endcase

    assign light[0] = ~|state; // Red if state = 00
    assign light[1] = state[1]; // Yellow if state = 01
    assign light[2] = state[0]; // Green if state = 10. State 11 is invalid.

endmodule