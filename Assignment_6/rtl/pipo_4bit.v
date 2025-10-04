`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 10:17:18
// Design Name: 
// Module Name: pipo_4bit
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


module pipo_4bit(
input clk,rst,
input [3:0] din,
output [3:0] out );

DFF_2 D3(.clk(clk) , .reset(rst) , .din(din[3]) , .out(out[3]));
DFF_2 D2(.clk(clk) , .reset(rst) , .din(din[2]) , .out(out[2]));
DFF_2 D1(.clk(clk) , .reset(rst) , .din(din[1]) , .out(out[1]));
DFF_2 D0(.clk(clk) , .reset(rst) , .din(din[0]) , .out(out[0]));

endmodule
