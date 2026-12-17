// 8-bit ALU top module.
// It only selects output from arith / logic / shift blocks and
// makes zero and negative flags.
`timescale 1ns/1ps
module alu8 (
    input  wire [7:0] a, b,
    input  wire [2:0] op,
    output reg  [7:0] y,
    output wire       zero, negative,
    output reg        carry, overflow
);
    localparam ADD=0, SUB=1, AND=2, OR=3, XOR=4, NOT=5, SHL=6, SHR=7;

    wire [7:0] arith_y, logic_y, shift_y;
    wire arith_carry, arith_ovf, shift_carry;

    alu_arith u_arith (.a(a), .b(b), .sub(op == SUB),
                       .y(arith_y), .carry(arith_carry), .overflow(arith_ovf));
    alu_logic u_logic (.a(a), .b(b), .op(op), .y(logic_y));
    alu_shift u_shift (.a(a), .right(op == SHR),
                       .y(shift_y), .carry(shift_carry));

    assign zero     = (y == 0);
    assign negative = y[7];

    always @* begin
        carry = 0; overflow = 0;
        case (op)
            ADD, SUB: begin
                y = arith_y; carry = arith_carry; overflow = arith_ovf;
            end
            AND, OR, XOR, NOT: y = logic_y;
            SHL, SHR: begin
                y = shift_y; carry = shift_carry;
            end
            default: y = 0;
        endcase
    end
endmodule
