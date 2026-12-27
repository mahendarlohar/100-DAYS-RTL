`timescale 1ns / 1ps

module dff_mux (
            input d,
            input clk,
            input rst,
            output reg q
);

reg mux_out;

always @(*)
begin
    mux_out = d;
end

always @(posedge clk or posedge rst)
begin
    if (rst)
        q <= 1'b0;
    else
        q <= mux_out;
end

endmodule
