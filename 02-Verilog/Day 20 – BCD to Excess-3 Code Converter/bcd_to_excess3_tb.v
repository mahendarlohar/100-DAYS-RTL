module bcd_to_excess3_tb;

    reg  [3:0] bcd;
    wire [3:0] excess3;

    integer i;

    bcd_to_excess3 DUT (
        .bcd(bcd),
        .excess3(excess3)
    );

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            bcd = i;
            #10;
        end

        $finish;
    end
initial  $monitor("TIME=%0t | BCD=%b (%0d) | EXCESS3=%b",
                  $time, bcd, bcd, excess3);

endmodule
