`timescale 1ns / 1ps

module dff_mux_tb;

reg d, clk, rst;
wire q;

dff_mux dut (
    .d(d),
    .clk(clk),
    .rst(rst),
    .q(q)
);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    
    rst = 1; d = 0;
    #10 rst = 0;

    d = 1; #10;

    d = 0; #10;

    d = 1; #10;

    d = 0; #10;

    $finish;
end

initial $monitor("Time=%0t | rst=%b | clk=%b | d=%b | q=%b",
              $time, rst, clk, d, q);

endmodule
