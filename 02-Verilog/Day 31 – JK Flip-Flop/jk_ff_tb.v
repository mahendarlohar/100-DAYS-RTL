`timescale 1ns / 1ps


module jk_ff_tb;
    reg clk, rst, j, k;
    wire q, q_bar;

    jk_ff uut (
        .clk(clk),
        .rst(rst),
        .j(j),
        .k(k),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        j = 0;
        k = 0;

        $monitor("Time=%0t | J=%b K=%b | Q=%b Q_bar=%b",
                  $time, j, k, q, q_bar);

        #10 rst = 0;

        #10 j = 0; k = 0;  // Hold
        #10 j = 0; k = 1;  // Reset
        #10 j = 1; k = 0;  // Set
        #10 j = 1; k = 1;  // Toggle
        #10 j = 1; k = 1;  // Toggle again

        #10 $finish;
    end

endmodule
