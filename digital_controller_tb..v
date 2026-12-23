`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 14:14:48
// Design Name: 
// Module Name: digital_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns / 1ps

module digital_controller_tb;

    // 1. Declare input signals
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    // 2. Declare output signal
    wire output_y;

    // 3. Instantiate the design
    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // 4. Apply test cases
    initial begin

        // Test Case 1
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;

        // Test Case 2
        reset = 1;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;

        // Test Case 3
        reset = 0;
        enable = 0;
        input_a = 1;
        input_b = 1;
        #10;

        // Test Case 4
        reset = 0;
        enable = 1;
        input_a = 0;
        input_b = 1;
        #10;

        // Test Case 5
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 0;
        #10;
         // Test Case 6: Missing / unknown input
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;
        #10;

    // Test Case 7: High-impedance input
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bz;
        #10;

        $finish;

    end

endmodule

