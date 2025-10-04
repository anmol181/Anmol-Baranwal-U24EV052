`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 17:15:00
// Design Name: 
// Module Name: uni_sh_tb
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


module uni_sh_tb();
reg [31:0] in;
reg [3:0] sel;
reg left;
wire [31:0] out;

uni_shift S(.in(in) , .sel(sel) , .left(left) , .out(out));

integer i;
initial begin
in = 32'h000001000;
left = 0;
for( i = 0;i < 16; i = i + 1) begin
sel = i;
if(i == 4) left = 1;
if(i == 8) left = 0;
if(i == 12) left = 1;
if(i == 14) left = 0;
#11 ;
end
#11 $finish;
end
endmodule
