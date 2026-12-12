module bcd_to_excess3 (
    input  [3:0] bcd,
    output reg [3:0] excess3
);

    always @(*) begin
        case (bcd)
            4'd0: excess3 = 4'b0011;
            4'd1: excess3 = 4'b0100;
            4'd2: excess3 = 4'b0101;
            4'd3: excess3 = 4'b0110;
            4'd4: excess3 = 4'b0111;
            4'd5: excess3 = 4'b1000;
            4'd6: excess3 = 4'b1001;
            4'd7: excess3 = 4'b1010;
            4'd8: excess3 = 4'b1011;
            4'd9: excess3 = 4'b1100;

            default: excess3 = 4'bxxxx;
        endcase
    end

endmodule
