`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:55:02
// Design Name: 
// Module Name: demux1n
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


module demux1n #(parameter N = 8)(
input f,enable,
input [$clog2(N) - 1 : 0] sel,
output [N - 1:0] o
    );
    assign o = !enable ? 0 : (f << sel);
endmodule
