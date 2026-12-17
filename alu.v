// 8-bit ALU: ADD SUB AND OR XOR NOT SHL SHR, flags Z/N/C/V.
`timescale 1ns/1ps
module alu8 (
    input  wire [7:0] a, b,
    input  wire [2:0] op,
    output reg  [7:0] y,
    output wire       zero, negative,
    output reg        carry, overflow
);
    localparam ADD=0,SUB=1,AND=2,OR=3,XOR=4,NOT=5,SHL=6,SHR=7;
    reg [8:0] wide;
    assign zero = (y == 0);
    assign negative = y[7];
    always @* begin
        carry=0; overflow=0; wide=0; y=0;
        case (op)
            ADD: begin wide={1'b0,a}+{1'b0,b}; y=wide[7:0]; carry=wide[8];
                       overflow=(a[7]==b[7]) && (y[7]!=a[7]); end
            SUB: begin wide={1'b0,a}-{1'b0,b}; y=wide[7:0]; carry=~wide[8];
                       overflow=(a[7]!=b[7]) && (y[7]!=a[7]); end
            AND: y=a&b;  OR: y=a|b;  XOR: y=a^b;  NOT: y=~a;
            SHL: begin y={a[6:0],1'b0}; carry=a[7]; end
            SHR: begin y={1'b0,a[7:1]}; carry=a[0]; end
        endcase
    end
endmodule
