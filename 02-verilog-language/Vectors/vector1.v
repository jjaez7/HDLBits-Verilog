// A vector is a data structure that manages multiple bits under a single name.
// Packed declares the size before the vector name, while Unpacked declares it after the vector name.
// Using Part-Select([7:0]) allows you to select the entire vector or only the desired bit range.

`default_nettype none     // Disable implicit nets. Reduces some types of bugs.
module top_module( 
    input wire [15:0] in,
    output wire [7:0] out_hi,
    output wire [7:0] out_lo );
	
    assign out_hi = in[15:8];
    assign out_lo = in[7:0];
endmodule
