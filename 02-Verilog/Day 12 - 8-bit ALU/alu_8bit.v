`timescale 1ns / 1ps

module alu_8bit (
    input [7:0] A, B,
    input [1:0] sel,
    output reg [7:0] Y
);

always @(*) begin

    case(sel)

        2'b00: Y = A + B;
        2'b01: Y = A - B;
        2'b10: Y = A & B;
        2'b11: Y = A | B;

        default: Y = 8'b0;

    endcase

end

endmodule
