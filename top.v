`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 11:04:22 AM
// Design Name: 
// Module Name: top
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

module top(
    input clk,
    input rst,
    input [2:0] adr1_rom,
    input [2:0] adr2_rom,
    input [2:0] adr3_rom,
    input [2:0] adr4_rom,
    input [2:0] adr_ram,
    output [3:0] annode,
    output [6:0] cathode,
    output rdy
);

wire w, w_r;
wire [1:0] da, sa1, sa2, sa3, sa4;
wire [2:0] rom_adr;
control_unit fsm (clk, rst, adr1_rom, adr2_rom, adr3_rom, adr4_rom, w, da, sa1, sa2, sa3, sa4, w_r, rom_adr);

wire [3:0] rom_data;
ROM rom (rom_adr, rom_data);

wire [3:0] data1, data2, data3, data4;
register_file rf (clk, rst, rom_data, w, da, sa1, sa2, sa3, sa4, data1, data2, data3, data4);

wire [7:0] c;
accumulator accumulator (data1, data2, data3, data4, c);

wire [7:0] result;
RAM ram (clk, rst, w_r, c, adr_ram, result);

wire en;
change_detect result_change (clk, rst, w_r, en);

wire [15:0] BCD;
bin2bcd converter (clk, rst, en, result, BCD, rdy);

wire [26:0] clk_s;
clk_driver driver (clk, rst, clk_s);

mult_seg_driver display (clk_s[16], rst, BCD, annode, cathode);

endmodule