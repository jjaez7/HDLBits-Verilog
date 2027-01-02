// Combinational always blocks (always @(*)) work the same as assign statements.
// Use reg for procedural assignments and wire for continuous assignments.
// Always use (*) in combinational blocks to avoid missing sensitivity signals.

module top_module(
    input a, 
    input b,
    output wire out_assign,
    output reg out_alwaysblock
);
	assign out_assign = a & b;
    always @(*)
        out_alwaysblock = a & b;
endmodule
