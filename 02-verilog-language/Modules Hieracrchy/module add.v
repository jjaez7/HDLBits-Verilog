// Learned how to instantiate multiple modules to build a 32-bit adder from two 16-bit adders.
// Understood how to split 32-bit vectors into upper and lower 16-bit sections using bit-select ranges.
// Corrected mistakes in instance naming, port connections, and passing the carry-out to the next adder's carry-in.

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire carry;
    add16 instance1 ( a[15:0], b[15:0], 1'b0, sum[15:0], carry );
    add16 instance2 ( a[31:16], b[31:16], carry, sum[31:16], );
endmodule
