`timescale 1ns/1ps

module encoder_tb;

    reg  [3:0] D;
    wire [1:0] Y;
    wire       Valid;

    // Instantiate the encoder
    encoder uut (
        .D(D),
        .Y(Y),
        .Valid(Valid)
    );

    initial begin
        $dumpfile("encoder.vcd");
        $dumpvars(0, encoder_tb);

        $display("Time\tD\tY\tValid");
        $monitor("%0t\t%b\t%b\t%b", $time, D, Y, Valid);

        // Test cases
        D = 4'b0000; #10;
        D = 4'b0001; #10;
        D = 4'b0010; #10;
        D = 4'b0100; #10;
        D = 4'b1000; #10;

        // Multiple inputs HIGH
        D = 4'b0011; #10;
        D = 4'b0110; #10;
        D = 4'b1111; #10;

        $finish;
    end

endmodule
