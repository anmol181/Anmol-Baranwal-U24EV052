`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:55:35
// Design Name: 
// Module Name: demux1n_tb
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


module demux1n_tb();
parameter N = 8;
reg f;
reg [$clog2(N) - 1:0] sel;
reg en;
wire [N-1:0] out;

demux1n #(.N(N)) D1(.f(f), .sel(sel) , .enable(en) , .o(out));

integer i;
initial begin
for(i = 31; i >= 0 ;i = i - 1) begin
{en,f,sel} = i;
#5;
end
#5 $finish;
end
endmodule