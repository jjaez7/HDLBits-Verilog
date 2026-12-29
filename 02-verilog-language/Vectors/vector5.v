// ^ : Bitwise XOR (1 if two bits are different).
// ~^ : Bitwise XNOR (1 if two bits are equal).
// ~a ^ a : Always 1 because a and its inverse are always different.


module top_module (
    input a, b, c, d, e,
    output [24:0] out
);

    assign out = ~{{5{a}},{5{b}},{5{c}},{5{d}},{5{e}}}
                 ^ {5{a,b,c,d,e}};

endmodule