`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 11:56:32
// Design Name: 
// Module Name: demux1x2_tb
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


module demux1x2_tb();
reg f;
reg sel;
reg en;
wire [1:0] out;

demux1x2 D1(.f(f), .sel(sel) , .enable(en) , .o(out));

integer i;
initial begin
for(i = 7; i >= 0 ;i = i - 1) begin
{en,f,sel} = i;
#5;
end
#5 $finish;
end
endmodule
