`timescale 1ns / 1ps

module sync_counter_tb;

    reg clk, rst;
    wire [3:0] count;

    sync_counter dut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    always #5 clk = ~clk;

    initial begin

        $monitor("Time=%0t | CLK=%b RST=%b COUNT=%b",
                  $time, clk, rst, count);

        clk = 0;
        rst = 1;

        #12;
        rst = 0;

        repeat (20)
            #10;

        rst = 1;
        #10;

        rst = 0;
        #50;

        $finish;
    end

endmodule
