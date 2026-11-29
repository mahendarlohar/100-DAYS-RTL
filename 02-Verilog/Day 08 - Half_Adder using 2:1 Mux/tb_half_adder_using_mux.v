`timescale 1ns / 1ps

module tb_half_adder_using_mux;

    reg a, b;
    wire sum, carry;

   reg [1:0] i;

    half_adder_using_mux DUT (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin

        for (i = 0; i < 4; i = i + 1) begin

            {a, b} = i;
            #10;

        end

        $finish;

    end
initial $monitor("TIME=%0t | A=%b B=%b | SUM=%b CARRY=%b",
                 $time, a, b, sum, carry);
endmodule
