`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:13:23
// Design Name: 
// Module Name: decode2x4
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


module decode2x4(
input [1:0] in,
input enable,
output [3:0] o
    );
    assign o = !enable ? 4'b0000 : (4'b1 << in);
endmodule
