`timescale 1ns / 1ps

module d_ff_tb;

reg clk;
reg rst;
reg D;

wire Q;
wire Qbar;

// DUT instantiation
d_ff dut (
    .clk(clk),
    .rst(rst),
    .D(D),
    .Q(Q),
    .Qbar(Qbar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test stimulus
initial begin
    rst = 1;
    D = 0;
 // Asynchronous reset check
    #2 rst = 0;
    #3 rst = 1;
    
    #10;
    rst = 0;

    #2 D = 1;
    #10 D = 0;
    #10 D = 1;
    #10 D = 1;
    #10 D = 0;

   
    #15;

    $finish;
end

initial  $monitor("Time=%0t | rst=%b | clk=%b | D=%b | Q=%b | Qbar=%b",
              $time, rst, clk, D, Q, Qbar);

endmodule
