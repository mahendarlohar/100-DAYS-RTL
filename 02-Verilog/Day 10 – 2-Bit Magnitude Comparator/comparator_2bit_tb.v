module comparator_2bit_tb;

reg [1:0] a, b;

wire a_gt_b;
wire a_lt_b;
wire a_eq_b;

comparator_2bit DUT(
                      .a(a),
                        .b(b),
                        .a_gt_b(a_gt_b),
                        .a_lt_b(a_lt_b),
                        .a_eq_b(a_eq_b)
                    );

initial begin

   a = 2'b00; b = 2'b00; #10;
    a = 2'b00; b = 2'b01; #10;
    a = 2'b01; b = 2'b00; #10;
    a = 2'b01; b = 2'b01; #10;
    a = 2'b10; b = 2'b00; #10;
    a = 2'b10; b = 2'b01; #10;
    a = 2'b10; b = 2'b10; #10;
    a = 2'b10; b = 2'b11; #10;
    a = 2'b11; b = 2'b00; #10;
    a = 2'b11; b = 2'b01; #10;
    a = 2'b11; b = 2'b10; #10;
    a = 2'b11; b = 2'b11; #10;

    $finish;

end

initial  $monitor("TIME=%0t | A=%b B=%b | GT=%b LT=%b EQ=%b",
                    $time, a, b, a_gt_b, a_lt_b, a_eq_b
                    );
endmodule
