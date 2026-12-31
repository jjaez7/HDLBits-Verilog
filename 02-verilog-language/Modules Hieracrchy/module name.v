// Named port connections use .port_name(signal_name) to connect module ports.
// Port connections can be written in any order.
// They improve code readability and make modules easier to maintain.
// Port order changes do not affect connections as long as port names remain the same.
// It works fine even if you add a comma at the end of the definition.

module top_module ( 
    input a, 
    input b, 
    input c,
    input d,
    output out1,
    output out2
);
    mod_a instance1(
        .out1(out1),
        .out2(out2),
        .in1(a),
        .in2(b),
        .in3(c),
        .in4(d),
    );
endmodule