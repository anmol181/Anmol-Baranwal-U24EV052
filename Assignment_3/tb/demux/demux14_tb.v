`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:47:32
// Design Name: 
// Module Name: demux14_tb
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


module demux14_tb();
reg f;
reg [1:0] sel;
reg en;
wire [3:0] out;

demux14 D1(.f(f), .sel(sel) , .enable(en) , .o(out));

integer i;
initial begin
for(i = 15; i >= 0 ;i = i - 1) begin
{en,f,sel} = i;
#5;
end
#5 $finish;
end
endmodule
