`timescale 1ns / 1ps
`timescale 1ns / 1ps

module d_ff_tb;

    reg clk, rst, D;
    wire Q;

    d_ff dut (
        .clk(clk),
        .rst(rst),
        .D(D),
        .Q(Q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        D = 0;

        #10;
        rst = 0;

        D = 1; #10;
        D = 0; #10;
        D = 1; #10;

        rst = 1; #10;
        rst = 0;

        D = 1; #10;

        $finish;
    end

initial   $monitor("Time=%0t | clk=%b rst=%b D=%b Q=%b",
                  $time, clk, rst, D, Q);

endmodule
