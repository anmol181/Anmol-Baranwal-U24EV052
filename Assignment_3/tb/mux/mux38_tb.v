`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:06:16
// Design Name: 
// Module Name: mux38_tb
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


module mux38_tb();

reg [7:0] in;
reg [2:0] sel;
wire out;

mux38 M1(.in(in), .f(out) , .sel(sel));
integer i;

initial begin
for(i = 1; i < 1<<10 ; i = i+100) begin
{sel,in} = i;
#5;
end
#5 $finish;
end
endmodule

