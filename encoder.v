// 4-to-2 Priority Encoder
// Input : 4-bit D
// Output: 2-bit Y
// Valid : Indicates whether any input is HIGH

module encoder (
    input  wire [3:0] D,
    output reg  [1:0] Y,
    output reg        Valid
);

    always @(*) begin
        // Default values
        Y     = 2'b00;
        Valid = 1'b1;

        // Priority: D[3] > D[2] > D[1] > D[0]
        if (D[3])
            Y = 2'b11;
        else if (D[2])
            Y = 2'b10;
        else if (D[1])
            Y = 2'b01;
        else if (D[0])
            Y = 2'b00;
        else begin
            Y     = 2'b00;
            Valid = 1'b0;
        end
    end

endmodule
