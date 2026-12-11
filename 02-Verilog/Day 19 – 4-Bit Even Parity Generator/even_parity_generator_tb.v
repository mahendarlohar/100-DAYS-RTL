`timescale 1ns / 1ps


module even_parity_generator_tb;

    reg [3:0] data;
    wire parity;

    integer i;

    even_parity_generator DUT (
        .data(data),
        .parity(parity)
    );

    initial begin

        $monitor("TIME=%0t | DATA=%b | PARITY=%b",
                  $time, data, parity);

        for (i = 0; i < 16; i = i + 1) begin
            data = i;
            #10;
        end

        $finish;
    end

endmodule
