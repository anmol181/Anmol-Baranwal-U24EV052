`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 11:51:13
// Design Name: 
// Module Name: psiso_4bit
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


module psiso_4bit(
input clk,rst,on,serial_en,in,
input [3:0] din,
output out
    );
    wire [3:0] qout;
    wire [3:0] qin;
    assign qin = on ? serial_en ? {in,qout[3:1]} : din : qout;
    
    DFF_2 D3(.clk(clk) , .reset(rst) , .din(qin[3]) , .out(qout[3]));
    DFF_2 D2(.clk(clk) , .reset(rst) , .din(qin[2]) , .out(qout[2])); 
    DFF_2 D1(.clk(clk) , .reset(rst) , .din(qin[1]) , .out(qout[1]));
    DFF_2 D0(.clk(clk) , .reset(rst) , .din(qin[0]) , .out(qout[0]));
    
    assign out = qout[0]; 
endmodule
