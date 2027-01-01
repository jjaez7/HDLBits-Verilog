// A carry-select adder calculates two possible results in parallel.
// A MUX selects the correct result using the carry from the lower 16 bits.

// The upper adders use cin = 0 and cin = 1 separately.
// Their carry-out values are not needed.

// I was confused about why two adders were needed.
// They calculate both possibilities before the actual carry is known.


module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);	
    wire carry;
	wire [15:0] result0, result1;
	wire unused0, unused1;
    
    add16 instance1 (
    	a[15:0], b[15:0], 1'b0,
    sum[15:0], carry
	);
    
    add16 instance2 (
        a[31:16], b[31:16], 1'b0,
    result0, unused0
    );
    
    add16 instance3 (
        a[31:16], b[31:16], 1'b1,
    result1, unused1
    );
    
    assign sum[31:16] = carry ? result1 : result0;
endmodule
