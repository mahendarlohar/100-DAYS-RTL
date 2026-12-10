
module parity_generator (
    input  [3:0] data_in,
    input        parity_type,
    output       parity_bit
);

assign parity_bit = ^data_in ^ parity_type;

endmodule
