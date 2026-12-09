`timescale 1ns / 1ps

module barrel_shifter_tb;

    reg [3:0] A;
    reg [1:0] shift;
    reg dir;

    wire [3:0] Y;

    integer i, j;

    barrel_shifter DUT (
        .A(A),
        .shift(shift),
        .dir(dir),
        .Y(Y)
    );

    initial begin

        $monitor("TIME=%0t | A=%b | DIR=%b | SHIFT=%b | Y=%b",
                  $time, A, dir, shift, Y);

        A = 4'b1011;

        for (i = 0; i < 2; i = i + 1) begin
            dir = i;

            for (j = 0; j < 4; j = j + 1) begin
                shift = j;
                #10;
            end
        end

        // Test another input
        A = 4'b1101;

        for (i = 0; i < 2; i = i + 1) begin
            dir = i;

            for (j = 0; j < 4; j = j + 1) begin
                shift = j;
                #10;
            end
        end

        $finish;

    end

endmodule

