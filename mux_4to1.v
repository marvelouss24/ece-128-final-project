`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:56:05 AM
// Design Name: 
// Module Name: mux_4to1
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


module mux_4to1(
input [1:0] sel,
input [15:0] BCD,
output reg [3:0] bcd_digit
);

always @(*)
    begin
        case(sel)
            2'b00 : bcd_digit = BCD[3:0];
            2'b01 : bcd_digit = BCD[7:4];
            2'b10 : bcd_digit = BCD[11:8];
            2'b11 : bcd_digit = BCD[15:12];
            default : bcd_digit = 4'b0000;
        endcase
    end
    
endmodule

