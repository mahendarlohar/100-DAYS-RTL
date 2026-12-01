`timescale 1ns / 1ps

module tb_full_adder;

reg A, B, Cin;
wire Sum, Cout;

reg [2:0] i;

full_adder DUT (
                .A(A),
                .B(B),
                .Cin(Cin),
                .Sum(Sum),
                .Cout(Cout)
                );

initial begin
    for (i = 0; i < 8; i = i + 1) begin
        {A, B, Cin} = i;
        #10;
    end
 $finish;

end

initial $monitor("TIME=%0t A=%b B=%b Cin=%b Sum=%b Cout=%b",
              $time, A, B, Cin, Sum, Cout);

endmodule
