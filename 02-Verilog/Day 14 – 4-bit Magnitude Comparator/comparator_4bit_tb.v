module tb;

reg [3:0] A, B;
wire A_GT_B, A_LT_B, A_EQ_B;

comparator_4bit dut(
    .A(A),
    .B(B),
    .A_GT_B(A_GT_B),
    .A_LT_B(A_LT_B),
    .A_EQ_B(A_EQ_B)
);

initial begin

    A = 4'd10; B = 4'd5;
    #10;

    A = 4'd3; B = 4'd8;
    #10;

    A = 4'd7; B = 4'd7;
    #10;

    A = 4'd15; B = 4'd1;
    #10;

    $finish;
end

// Monitor
initial begin
    $monitor("Time=%0t A=%d B=%d GT=%b LT=%b EQ=%b",
              $time, A, B, A_GT_B, A_LT_B, A_EQ_B);
end

endmodule
