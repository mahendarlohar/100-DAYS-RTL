
module parity_generator_tb;

reg [3:0] data_in;
reg parity_type;
wire parity_bit;

parity_generator dut (
    .data_in(data_in),
    .parity_type(parity_type),
    .parity_bit(parity_bit)
);

initial begin

    data_in = 4'b0000; parity_type = 0; #10;
    data_in = 4'b1010; parity_type = 0; #10;
    data_in = 4'b1111; parity_type = 0; #10;
    data_in = 4'b1011; parity_type = 1; #10;
    data_in = 4'b1100; parity_type = 1; #10;

    $finish;
end

initial begin
    $monitor("Data=%b Type=%b Parity=%b",
              data_in, parity_type, parity_bit);
end

endmodule
