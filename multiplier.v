`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 02:32:33 PM
// Design Name: 
// Module Name: multiplier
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


module multiplier(
    input [3:0] a, 
    input [3:0] b, 
    output [7:0] p
);

wire [3:0]m0;
wire [4:0]m1;
wire [5:0]m2;
wire [6:0]m3;

wire [7:0] s1,s2,s3;

assign m0 = a * b[0];
assign m1 = (a * b[1]) << 1;
assign m2 = (a * b[2]) << 2;
assign m3 = (a * b[3]) << 3;


assign s1 = m1 + m0;
assign s2 = m2 + m3;
assign s3 = s2 + s1;
assign p =  s3;

endmodule

