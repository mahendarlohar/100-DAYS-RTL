`timescale 1ns / 1ps

module alu_8bit_tb;

    reg [7:0] A, B;
    reg [1:0] sel;

    wire [7:0] Y;

    integer i;

    alu_8bit DUT (
        .A(A),
        .B(B),
        .sel(sel),
        .Y(Y)
    );

    initial begin
        // Addition
        sel = 2'b00;
        A = 8'd10; B = 8'd5;
        #10;

        A = 8'd20; B = 8'd30;
        #10;

        // Subtraction
        sel = 2'b01;
        A = 8'd10; B = 8'd5;
        #10;

        A = 8'd50; B = 8'd20;
        #10;

        // AND
        sel = 2'b10;
        A = 8'b11001100; B = 8'b10101010;
        #10;

        // OR
        sel = 2'b11;
        A = 8'b11001100; B = 8'b10101010;
        #10;

        // Additional test cases
        for (i = 0; i < 4; i = i + 1) begin
            sel = i;
            A = 8'd15;
            B = 8'd3;
            #10;
        end

        $finish;

    end
initial  $monitor("TIME=%0t | A=%0d | B=%0d | SEL=%b | Y=%0d",
                  $time, A, B, sel, Y);
    
endmodule
