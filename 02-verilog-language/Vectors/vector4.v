// Replication operator {N{vector}} repeats a vector N times.
// Sign extension preserves the original sign by repeating the MSB.

module top_module (
    input [7:0] in,
    output [31:0] out );//

    // assign out = { replicate-sign-bit , the-input };
    assign out = {{24{in[7]}}, in};
endmodule
