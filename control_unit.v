`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 02:12:27 PM
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input clk,
    input rst,
    input [2:0] adr1_rom,
    input [2:0] adr2_rom,
    input [2:0] adr3_rom,
    input [2:0] adr4_rom,
    output reg w,
    output reg [1:0] da,
    output reg [1:0] sa1,
    output reg [1:0] sa2,
    output reg [1:0] sa3,
    output reg [1:0] sa4,
    output reg w_r,
    output reg [2:0] rom_adr
);

localparam idle = 3'b000,
           load_a = 3'b001,
           load_b = 3'b010,
           load_c = 3'b011,
           load_d = 3'b100,
           write = 3'b101,
           read = 3'b110;
           
reg [2:0] present_state;
reg [2:0] next_state;

always @ (posedge clk) begin
    if (rst) begin
        present_state <= idle;
    end
    else
        present_state <= next_state;
end

always @ (adr1_rom or adr2_rom or present_state) begin
    sa1 = 2'b00;
    sa2 = 2'b01;
    sa3 = 2'b10;
    sa4 = 2'b11;
    rom_adr = 3'bxxx;
    w = 1'b0;
    da = 2'bxx;
    w_r = 1'b0;
    case(present_state)
        idle: begin
            rom_adr = 3'bxxx;
            w = 1'b0;
            da = 2'bxx;
            w_r = 1'b0;
            next_state = load_a;
        end
        load_a: begin
            rom_adr = adr1_rom;
            w = 1'b1;
            da = 2'b00;
            w_r = 1'b0;
            next_state = load_b;
        end
        load_b: begin
            rom_adr = adr2_rom;
            w = 1'b1;
            da = 2'b01;
            w_r = 1'b0;
            next_state = load_c;
        end
        load_c: begin
            rom_adr = adr3_rom;
            w = 1'b1;
            da = 2'b10;
            w_r = 1'b0;
            next_state = load_d;
        end
        load_d: begin
            rom_adr = adr4_rom;
            w = 1'b1;
            da = 2'b11;
            w_r = 1'b0;
            next_state = write;
        end
        write: begin
            rom_adr = 3'bxxx;
            w = 1'b0;
            da = 2'bx;
            w_r = 1'b1;
            next_state = read;
        end
        read: begin
            rom_adr = 3'bxxx;
            w = 1'b0;
            da = 2'bx;
            w_r = 1'b0;
            next_state = read;
        end
        default: next_state = idle;
    endcase    
end
endmodule
