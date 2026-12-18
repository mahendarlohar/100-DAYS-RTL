`timescale 1ns / 1ps


module stuck_at_fault_tb;
    reg A, B, C, D, E;

    wire Y, SA0P, SA1P;

    integer i;

    stuck_at_fault dut (
        .A(A),
        .B(B),
        .C(C),
        .D(D),
        .E(E),
        .Y(Y),
        .SA0P(SA0P),
        .SA1P(SA1P)
    );

    initial begin

        $monitor("Time=%0t A=%b B=%b C=%b D=%b E=%b | Y=%b SA0P=%b SA1P=%b",
                  $time, A, B, C, D, E, Y, SA0P, SA1P);

        for (i = 0; i < 32; i = i + 1) begin

            {A, B, C, D, E} = i;

            #10;

            if (Y != SA0P)
                $display("SA0 FAULT DETECTED at input = %b",
                         {A,B,C,D,E});

            if (Y != SA1P)
                $display("SA1 FAULT DETECTED at input = %b",
                         {A,B,C,D,E});

        end

        $finish;

    end

endmodule
