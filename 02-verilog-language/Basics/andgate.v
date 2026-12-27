//• & (Bitwise AND): Performs a bit-by-bit AND operation between corresponding bits. (Using & as you did is the standard way to model a hardware AND gate.)
//• && (Logical AND): Evaluates whether each operand is true (non-zero) or false (zero) and always returns a single 1-bit result (1 or 0). It is mainly used in conditional statements like if (a && b).

module top_module( 
    input a, 
    input b, 
    output out );
	assign out = a & b;
endmodule
