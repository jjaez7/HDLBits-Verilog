// Instantiate child modules to connect multiple modules and build a larger circuit.

// Instance syntax: moduleName instanceName (signals to connect to);

// Connect ports in the order they are declared or .You can connect using the port name (signal name).

// Use the existing module name, and specify the instance name directly.

module top_module ( input a, input b, output out );
    mod_a instance1 (a, b, out);
endmodule
