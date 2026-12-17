// Shift part of ALU: shift left / shift right by 1.
// Bit that falls out goes to carry.
`timescale 1ns/1ps
module alu_shift (
    input  wire [7:0] a,
    input  wire       right,   // 0 = left, 1 = right
    output wire [7:0] y,
    output wire       carry
);
    assign y     = right ? {1'b0, a[7:1]} : {a[6:0], 1'b0};
    assign carry = right ? a[0] : a[7];
endmodule
