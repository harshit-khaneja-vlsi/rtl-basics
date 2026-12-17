// Next-state logic for "1011" detector.
// State name = last bits matched till now. S101 means we have
// seen 1,0,1 and waiting for final 1.
// Overlapping is allowed, eg 1011011 should detect twice.
`timescale 1ns/1ps
module seq_detector_next (
    input  wire [2:0] state,
    input  wire       din,
    output reg  [2:0] next_state
);
    localparam S0=0, S1=1, S10=2, S101=3, S1011=4;
    always @* begin
        case (state)
            S0:    next_state = din ? S1    : S0;
            S1:    next_state = din ? S1    : S10;
            S10:   next_state = din ? S101  : S0;
            S101:  next_state = din ? S1011 : S10;
            S1011: next_state = din ? S1    : S10;
            default: next_state = S0;
        endcase
    end
endmodule
