// Logic operations of ALU: AND, OR, XOR, NOT (op picks one)
`timescale 1ns/1ps
module alu_logic (
    input  wire [7:0] a, b,
    input  wire [2:0] op,    // same op encoding as top
    output reg  [7:0] y
);
    always @* begin
        case (op)
            2: y = a & b;   // AND
            3: y = a | b;   // OR
            4: y = a ^ b;   // XOR
            5: y = ~a;      // NOT
            default: y = 0;
        endcase
    end
endmodule
