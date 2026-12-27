// A 32-bit vector can be divided into 4 bytes, each 8 bits.
// An endianness conversion preserves the bits within each byte while reversing only the byte order.
// Since assign connects input and output without changing the input, it can reference multiple parts.
module top_module( 
    input [31:0] in,
    output [31:0] out );//

    assign out[31:24] = in[7:0];
    assign out[7:0] = in[31:24];
    assign out[23:16] = in[15:8];
    assign out[15:8] = in[23:16];

endmodule