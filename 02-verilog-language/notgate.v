// • ~ (Bitwise NOT operator): Inverts every single bit individually (e.g., ~4'b1010 → 4'b0101). When representing a hardware inverter (NOT gate), assign out = ~in; is more commonly used as the standard.
// • ! (Logical NOT operator): Evaluates whether the entire value is true (non-zero) or false (zero) and always outputs a 1-bit result (1** or 0) (e.g., !4'b1010 → 1'b0).

module top_module( input in, output out );
	assign out = !in;
endmodule
