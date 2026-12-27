// At first, I couldn't tell the difference between an AND gate and a NOR gate, so I wrote a || b, but I later realized this was an OR gate Since the NOR gate is the opposite of the OR gate, it should have an ! attached
// The NOR gate outputs 1 when both a and b are 0, and 0 if either one is 1
module top_module( 
    input a, 
    input b, 
    output out );
    assign out = !(a || b);
endmodule
