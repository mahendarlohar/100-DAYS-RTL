module complement_generator (
    input  [3:0] A,
    output [3:0] ones_comp,
    output [3:0] twos_comp
);

    assign ones_comp = ~A;
    assign twos_comp = ~A + 4'b0001;

endmodule
