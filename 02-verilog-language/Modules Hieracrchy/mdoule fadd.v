// Two add16 modules can be connected to build a 32-bit adder.
// The carry from the lower 16 bits goes to the upper 16 bits.

// A full adder uses XOR to calculate sum.
// Carry-out is generated when at least two inputs are 1.

// Use assign to give values to wires.
// Variable names cannot contain spaces.

module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire carry;
	wire unused_carry;
    
    add16 instance1 (
        a[15:0], b[15:0], 1'b0,
        sum[15:0], carry
    );

    add16 instance2 (
        a[31:16], b[31:16], carry,
        sum[31:16], unused_carry
    );

endmodule

module add1 ( input a, input b, input cin,   output sum, output cout );	
    assign sum = a ^ b ^ cin;
    assign cout = (a&b) | (a&cin) | (b&cin);

endmodule
