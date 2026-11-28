`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 02:36:43 PM
// Design Name: 
// Module Name: accumulator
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


module accumulator(
    input [3:0] axx, axy, bxx, byx,
    output [7:0] c
);

wire [7:0] addend1, addend2;

multiplier mult1 (axx, bxx, addend1);
multiplier mult2 (axy, byx, addend2);

assign c =  addend1 + addend2;

endmodule
