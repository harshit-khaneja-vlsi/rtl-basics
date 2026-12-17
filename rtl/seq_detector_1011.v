// "1011" sequence detector top. Moore FSM, so detected depends
// only on current state. State register is here, next-state
// logic is in separate file.
`timescale 1ns/1ps
module seq_detector_1011 (
    input  wire clk, rst_n, din,
    output wire detected
);
    localparam S0 = 0, S1011 = 4;
    reg  [2:0] state;
    wire [2:0] next_state;

    seq_detector_next u_next (.state(state), .din(din),
                              .next_state(next_state));

    assign detected = (state == S1011);

    always @(posedge clk or negedge rst_n)
        if (!rst_n) state <= S0;
        else        state <= next_state;
endmodule
