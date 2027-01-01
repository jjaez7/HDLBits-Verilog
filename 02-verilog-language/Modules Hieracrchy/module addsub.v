// Learned how to use XOR and the replication operator to conditionally invert a 32-bit input.
// Learned how to implement subtraction using two's complement: a + ~b + 1.
// Understood how to pass the carry-out from the lower 16-bit adder to the upper 16-bit adder.
// I mistakenly used the wrong vector declaration, adder output range, and carry-in connection.
// Learned to use the modified input (b XOR {32{sub}}) instead of the original b.

module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);

    wire clear1, clear2;
    wire [31:0] c;

    assign c = b ^ {32{sub}};

    add16 instance1 (
        a[15:0], c[15:0], sub,
        sum[15:0], clear1
    );

    add16 instance2 (
        a[31:16], c[31:16], clear1,
        sum[31:16], clear2
    );

endmodule