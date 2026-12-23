`timescale 1ns / 1ps

module mux_3_1(
    input A, B, C,
    input S1, S0,
    output reg Y
);

always @(*) begin
    case ({S1, S0})
        2'b00: Y = A;
        2'b01: Y = B;
        2'b10: Y = C;
        2'b11: Y = 1'b0;
        default: Y = 1'b0;
    endcase
end

endmodule
