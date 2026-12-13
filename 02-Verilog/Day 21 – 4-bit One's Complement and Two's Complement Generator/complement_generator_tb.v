module tb_complement_generator;

    reg  [3:0] A;
    wire [3:0] ones_comp;
    wire [3:0] twos_comp;

    integer i;

    complement_generator DUT (
        .A(A),
        .ones_comp(ones_comp),
        .twos_comp(twos_comp)
    );

    initial begin

        for (i = 0; i < 16; i = i + 1) begin
            A = i;
            #10;
        end

        $finish;
    end
initial  $monitor("TIME=%0t | A=%b | ONES=%b | TWOS=%b",
                  $time, A, ones_comp, twos_comp);
endmodule
