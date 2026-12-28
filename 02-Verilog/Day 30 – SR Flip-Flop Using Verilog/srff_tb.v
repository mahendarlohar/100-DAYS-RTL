`timescale 1ns / 1ps


module srff_tb;

    reg clk, rst, s, r;
    wire q, q_bar;

    // DUT Instantiation
    srff uut (
        .clk(clk),
        .rst(rst),
        .s(s),
        .r(r),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock Generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Testbench
    initial begin

        $monitor("Time=%0t | CLK=%b RST=%b S=%b R=%b | Q=%b Q_bar=%b",
                  $time, clk, rst, s, r, q, q_bar);

        rst = 1; s = 0; r = 0;

        #10 rst = 0;

        #10 s = 0; r = 0;  // Hold

        #10 s = 1; r = 0;  // Set

        #10 s = 0; r = 0;  // Hold

        #10 s = 0; r = 1;  // Reset

        #10 s = 1; r = 1;  // Invalid

        #10 $finish;

    end

endmodule
v
