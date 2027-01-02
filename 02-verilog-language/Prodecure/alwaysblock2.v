// Clocked always blocks use flip-flops and update outputs at the clock's rising edge.
// Blocking assignments (=) are used in combinational always blocks.
// Non-blocking assignments (<=) are used in clocked always blocks.
// Clocked circuits have delayed outputs compared to combinational circuits.

// synthesis verilog_input_version verilog_2001
module top_module(
    input clk,
    input a,
    input b,
    output wire out_assign,
    output reg out_always_comb,
    output reg out_always_ff   );
    
	assign out_assign = a ^ b;
    always @(*)
        out_always_comb = a ^ b;
    always @(posedge clk)
        out_always_ff = a ^ b;

endmodule
