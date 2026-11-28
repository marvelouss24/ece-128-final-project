`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 11:35:41 AM
// Design Name: 
// Module Name: top_tb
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

module top_tb;

reg clk;
reg rst;
reg [2:0] adr1_rom;
reg [2:0] adr2_rom;
reg [2:0] adr3_rom;
reg [2:0] adr4_rom;
reg [2:0] adr_ram;
wire [3:0] annode;
wire [6:0] cathode;
wire rdy;

top uut (clk, rst, adr1_rom, adr2_rom, adr3_rom, adr4_rom, adr_ram, annode, cathode, rdy);

always #5 clk = ~clk;

initial begin 
    clk = 1'b0; rst = 1'b1; adr1_rom = 3'd0; adr2_rom = 3'd0; adr3_rom = 3'd0; adr4_rom = 3'd0; adr_ram = 3'd0;
    
    #20 rst = 1'b0; adr1_rom = 3'd0; adr2_rom = 3'd1; adr3_rom = 3'd4; adr4_rom = 3'd6; adr_ram = 3'd0; // matrix multiplication for c11
    #450 rst = 1'b1;
    
    #20 rst = 1'b0; adr1_rom = 3'd0; adr2_rom = 3'd1; adr3_rom = 3'd5; adr4_rom = 3'd7; adr_ram = 3'd1; // matrix multiplication for c12
    #450 rst = 1'b1;
    
    #20 rst = 1'b0; adr1_rom = 3'd2; adr2_rom = 3'd3; adr3_rom = 3'd4; adr4_rom = 3'd6; adr_ram = 3'd2; // matrix multiplication for c21
    #450 rst = 1'b1;
    
    #20 rst = 1'b0; adr1_rom = 3'd2; adr2_rom = 3'd3; adr3_rom = 3'd5; adr4_rom = 3'd7; adr_ram = 3'd3; // matrix multiplication for c22
    #450 adr_ram = 3'd0; // overwritting ram address 0 with c22  
    
	#450 $stop;
	
end
endmodule
