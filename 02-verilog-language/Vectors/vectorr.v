//It was a problem to reverse the input value I solved it like this for now, but I think I could make it a bit easier later when I learn for-loops

module top_module( 
    input [7:0] in,
    output [7:0] out
);
    assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]};
endmodule
