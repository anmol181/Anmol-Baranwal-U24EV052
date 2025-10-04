`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 03:58:55
// Design Name: 
// Module Name: mux24_tb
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


module mux24_tb();
reg [3:0] in;
reg [1:0] sel;
wire out;

mux24 M1(.in(in), .f(out) , .sel(sel));
integer i;

initial begin
for(i = 0; i < 1<<6 ; i = i+1) begin
{sel,in} = i;
#5;
end
#5 $finish;
end
endmodule
