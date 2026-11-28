`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:49:29 AM
// Design Name: 
// Module Name: t_flip_flop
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


module t_flip_flop(
input T,
input clk,
input rst,
output reg Q
);

always @(posedge clk or posedge rst)begin
    if (rst)
        Q <= 0;
    else if (T)
        Q <= ~Q;
    else
        Q <= Q;
    end
    
endmodule