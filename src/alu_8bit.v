
`timescale 1ns/1ps

module alu_8bit(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [1:0] sel,
    output reg [7:0] y
);

always @(*) begin
    case(sel)
        2'b00: y = a + b;  // ADD
        2'b01: y = a - b;  // SUB
        2'b10: y = a & b;  // AND
        2'b11: y = a | b;  // OR

        default: y = 8'd0;
    endcase
end

endmodule
