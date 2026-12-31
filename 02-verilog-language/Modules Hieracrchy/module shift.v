// Correctly instantiated three DFF modules with unique instance names and connected their inputs and outputs in sequence.
// Learned that intermediate signals must be declared as separate wires without assigning them to other signals.
// Connected all three DFFs to the same clock to create a 3-bit shift register.

module top_module ( input clk, input d, output q );

    wire wire1, wire2;

    my_dff instance1 (clk, d, wire1);
    my_dff instance2 (clk, wire1, wire2);
    my_dff instance3 (clk, wire2, q);

endmodule