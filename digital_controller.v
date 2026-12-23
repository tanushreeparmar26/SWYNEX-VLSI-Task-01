`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.12.2026 11:44:16
// Design Name: 
// Module Name: digital_controller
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


module digital_controller(
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire output_y

    );
    
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
