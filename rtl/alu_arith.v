// Add/sub part of ALU. sub=0 means add, sub=1 means subtract.
// Using 9 bit result so carry out is easy to see.
`timescale 1ns/1ps
module alu_arith (
    input  wire [7:0] a, b,
    input  wire       sub,
    output wire [7:0] y,
    output wire       carry,
    output wire       overflow
);
    wire [8:0] wide = sub ? ({1'b0,a} - {1'b0,b}) : ({1'b0,a} + {1'b0,b});
    assign y = wide[7:0];
    // for subtract, carry=1 means no borrow (this is how most CPUs do it)
    assign carry = sub ? ~wide[8] : wide[8];
    assign overflow = sub ? ((a[7] != b[7]) && (y[7] != a[7]))
                          : ((a[7] == b[7]) && (y[7] != a[7]));
endmodule
