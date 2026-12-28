// {} concatenates multiple vectors into one larger vector.
// Every component must have a specified bit width.
// Concatenation can be used on both the left and right sides of assignments.
// Since I had to add two b1 bits to make 32 bits, it should have been something like "2'b11." I think I need to memorize it

module top_module (
    input [4:0] a, b, c, d, e, f,
    output [7:0] w, x, y, z );//

    // assign { ... } = { ... };
    assign {w, x, y, z} = {a, b, c, d, e, f, 2'b11};
endmodule
