`timescale 1ns / 1ps

module binary_to_gray_tb;
reg  [3:0] binary;
wire [3:0] gray;

integer i;

binary_to_gray dut (
    .binary(binary),
    .gray(gray)
);

initial begin

    $monitor("Time=%0t | Binary=%b | Gray=%b",
              $time, binary, gray);

    for (i = 0; i < 16; i = i + 1) begin
        binary = i;
        #10;
    end

    $finish;

end

endmodule
