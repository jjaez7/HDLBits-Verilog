//I have to fix forgetting the semicolons
//It seems easier to treat the operator as a variable than to look at the wires
module top_module ( 
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y );

    wire q1, q2, q3, s1, s2, s3;

    assign q1 = p1a && p1c && p1b;
    assign q2 = p1f && p1e && p1d;
    assign p1y = q1 || q2;

    assign s1 = p2a && p2b;
    assign s2 = p2c && p2d;
    assign p2y = s1 || s2;
endmodule
