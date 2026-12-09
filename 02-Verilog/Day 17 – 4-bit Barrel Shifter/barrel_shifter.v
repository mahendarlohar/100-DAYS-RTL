`timescale 1ns / 1ps



module barrel_shifter (
    input  [3:0] A,
    input  [1:0] shift,
    input        dir,
    output reg [3:0] Y
);

    always @(*) begin
        case (dir)
            1'b0: begin
                case (shift)
                    2'b00: Y = A;
                    2'b01: Y = A << 1;
                    2'b10: Y = A << 2;
                    2'b11: Y = A << 3;
                endcase
            end

            1'b1: begin
                case (shift)
                    2'b00: Y = A;
                    2'b01: Y = A >> 1;
                    2'b10: Y = A >> 2;
                    2'b11: Y = A >> 3;
                endcase
            end

            default: Y = 4'b0000;
        endcase
    end

endmodule


