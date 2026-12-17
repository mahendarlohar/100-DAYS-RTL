`timescale 1ns / 1ps

module d_ff(
    input clk,
    input rst,
    input D,
    output reg Q,
    output Qbar
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        Q <= 1'b0;
    else
        Q <= D;
end

assign Qbar = ~Q;

endmodule
