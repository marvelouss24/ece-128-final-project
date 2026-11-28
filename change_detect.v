`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 12:15:18 PM
// Design Name: 
// Module Name: change_detect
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


module change_detect(
    input clk,
    input rst,
    input w_r,
    output reg en
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        en <= 0;
    end
    else begin
        en <= w_r;
    end
end
endmodule
