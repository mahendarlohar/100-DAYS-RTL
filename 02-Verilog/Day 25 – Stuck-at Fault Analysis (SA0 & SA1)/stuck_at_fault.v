module stuck_at_fault (
    input wire A, B, C, D, E,

    output wire Y,
    output wire SA0P,
    output wire SA1P
);

    wire P, Q;

    // Internal logic
    assign P = A & (~B);
    assign Q = C & D & E;

    // Fault-free output
    assign Y = P | Q;

    // Stuck-at-0 fault at P
    assign SA0P = 1'b0 | Q;

    // Stuck-at-1 fault at P
    assign SA1P = 1'b1 | Q;

endmodule
