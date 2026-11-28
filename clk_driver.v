`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:50:20 AM
// Design Name: 
// Module Name: clk_driver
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

module clk_driver #(
parameter w = 26) (
input clk,
input rst,
output [w:0] Q
);

t_flip_flop T0(1'b1, clk, rst, Q[0]);

genvar i; 

    // Generate block containing the loop structure
    generate
        for (i = 1; i < w + 1; i = i + 1) begin : clk_divider
            t_flip_flop div (1'b1, Q[i -1], rst, Q[i]);
        end
    endgenerate
    
endmodule