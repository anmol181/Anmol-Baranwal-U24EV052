`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 11:05:30
// Design Name: 
// Module Name: siso_4bit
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


module sipo_4bit(
input clk,rst,in,on,
output [3:0] out 
    );
    wire [3:0] qout;
    wire [3:0] qin;
    assign qin = on ? {in,qout[3:1]} : qout;
    DFF_2 D3(.clk(clk) , .reset(rst) , .din(qin[3]) , .out(qout[3]));
    DFF_2 D2(.clk(clk) , .reset(rst) , .din(qin[2]) , .out(qout[2]));
    DFF_2 D1(.clk(clk) , .reset(rst) , .din(qin[1]) , .out(qout[1]));
    DFF_2 D0(.clk(clk) , .reset(rst) , .din(qin[0]) , .out(qout[0]));
    
    assign out = qout;
endmodule