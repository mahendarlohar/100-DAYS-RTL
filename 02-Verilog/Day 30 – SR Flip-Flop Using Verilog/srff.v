module srff (
             input wire clk, rst, s, r, 
             output reg q, q_bar);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 1'b0;
            q_bar <= 1'b1;
        end
        else begin
            case ({s, r})
                2'b00: begin q <= q;     q_bar <= q_bar; end // Hold
                2'b01: begin q <= 1'b0;  q_bar <= 1'b1;   end // Reset
                2'b10: begin q <= 1'b1;  q_bar <= 1'b0;   end // Set
                2'b11: begin q <= 1'bx;  q_bar <= 1'bx;   end // Invalid
            endcase
        end
    end

endmodule
