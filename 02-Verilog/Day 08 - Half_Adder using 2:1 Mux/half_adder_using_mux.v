
`timescale 1ns / 1ps
///Structural style

module mux2to1 (
    input  wire i0,
    input  wire i1,
    input  wire sel,
    output wire y
);

    assign y = sel ? i1 : i0;

endmodule


module half_adder_using_mux (
    input  wire a,
    input  wire b,
    output wire sum,
    output wire carry
);

    // Sum = A XOR B
    mux2to1 MUX1 (
        .i0(a),
        .i1(~a),
        .sel(b),
        .y(sum)
    );

    // Carry = A AND B
    mux2to1 MUX2 (
        .i0(1'b0),
        .i1(a),
        .sel(b),
        .y(carry)
    );

endmodule
