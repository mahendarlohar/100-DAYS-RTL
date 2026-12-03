`timescale 1ns / 1ps

module decoder_2to4_tb;

    reg A, B;
    wire [3:0] Y;

    reg [1:0] i;

    // DUT Instantiation
    decoder_2to4 DUT (
                    .A(A),
                    .B(B),
                    .Y(Y)
                    );

    // Test Stimulus
    initial begin

        // Apply all input combinations
        for (i = 0; i < 4; i = i + 1) begin

            {A, B} = i;
            #10;

        end

        $finish;

    end
initial begin
$monitor("%0t  | %b | %b | %b", $time, A, B, Y);
end
endmodule
