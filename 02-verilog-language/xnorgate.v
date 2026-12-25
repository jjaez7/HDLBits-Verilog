// XNOR outputs 1 when a and b are the same; if you write it as a^b, it outputs 1 when a and b are different
// The reason for using ~ instead of ! is that XNOR is a bitwise negation; ! is a true/false, meaning it is used only for logical negation
module top_module( 
    input a, 
    input b, 
    output out );
    assign out = ~(a ^ b);
endmodule
