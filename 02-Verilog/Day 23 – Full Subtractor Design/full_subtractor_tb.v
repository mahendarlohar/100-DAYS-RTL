`timescale 1ns / 1ps

module full_subtractor_tb;

reg A, B, Bin;
wire Difference, Bout;

full_subtractor dut (
    .A(A),
    .B(B),
    .Bin(Bin),
    .Difference(Difference),
    .Bout(Bout)
);

initial begin

    A=0; B=0; Bin=0; #10;
    A=0; B=0; Bin=1; #10;
    A=0; B=1; Bin=0; #10;
    A=0; B=1; Bin=1; #10;
    A=1; B=0; Bin=0; #10;
    A=1; B=0; Bin=1; #10;
    A=1; B=1; Bin=0; #10;
    A=1; B=1; Bin=1; #10;

    $finish;

end
initial 
    $monitor("Time=%0t A=%b B=%b Bin=%b Difference=%b Bout=%b",
              $time, A, B, Bin, Difference, Bout);

endmodule

