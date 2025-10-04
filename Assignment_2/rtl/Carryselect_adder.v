`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 02:15:05
// Design Name: 
// Module Name: Carryselect_adder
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


module Carryselect_adder(
input [15:0] a,b,
input cin,
output [15:0] sum,
output cout
    );
    assign {cout,sum} = cin ? a + b + 1'b1 : a + b;
endmodule
