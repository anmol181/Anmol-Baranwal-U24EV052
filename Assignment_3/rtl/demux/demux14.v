`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:46:55
// Design Name: 
// Module Name: demux14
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


module demux14(
input f,enable,
input [1:0] sel,
output [3:0] o
    );
    assign o = !enable ? 4'h0 : (f << sel);
endmodule
