// Learned how to connect 8-bit wire vectors and chain three DFF modules.
// Correctly connected each DFF output to the next DFF input using intermediate wires.
// Need to learn how to implement a 4-to-1 multiplexer using case or ternary operators.

module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output reg [7:0] q 
);

    wire [7:0] wire1, wire2, wire3;

    my_dff8 instance1 (clk, d, wire1);
    my_dff8 instance2 (clk, wire1, wire2);
    my_dff8 instance3 (clk, wire2, wire3);

    always @(*) begin
        case (sel)
            2'b00: q = d;
            2'b01: q = wire1;
            2'b10: q = wire2;
            2'b11: q = wire3;
        endcase
    end

endmodule