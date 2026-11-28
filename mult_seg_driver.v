`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:56:05 AM
// Design Name: 
// Module Name: mult_seg_driver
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


module mult_seg_driver(
input clk_refresh,
input rst,
input [15:0] BCD,
output [3:0] an,
output [6:0] cath
);

wire [1:0] sel;
wire [3:0] seg_decoder_in;
refresh_counter count (clk_refresh, rst, sel);
decoder_2to4 decoder(sel, an);
mux_4to1 mux (sel, BCD, seg_decoder_in);

BCD_to_7_segment_display display (seg_decoder_in, cath);

endmodule
