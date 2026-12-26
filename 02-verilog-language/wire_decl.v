//When a wire exists between the input and output, it can be declared and used outside of the module Since the final wire is ultimately the output, it can be omitted
`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
	
    wire a_b, c_d;
    wire outt;
    
    assign a_b = a && b;
    assign c_d = c && d;
    assign out = a_b || c_d;
    assign out_n = !(a_b || c_d);
    
endmodule
