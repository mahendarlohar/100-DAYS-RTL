`timescale 1ns / 1ps

module mux_3_1_tb;

reg A, B, C;
reg S1, S0;
wire Y;

mux_3_1 DUT (
    .A(A),
    .B(B),
    .C(C),
    .S1(S1),
    .S0(S0),
    .Y(Y)
);

initial begin
    A=1; B=0; C=1; S1=0; S0=0;
    #10;

    A=1; B=0; C=1; S1=0; S0=1;
    #10;

    A=1; B=0; C=1; S1=1; S0=0;
    #10;

    A=1; B=0; C=1; S1=1; S0=1;
    #10;

    $finish;

end

initial 
    $monitor("Time=%0t | A=%b B=%b C=%b | S1=%b S0=%b | Y=%b",
              $time, A, B, C, S1, S0, Y);

endmodule
