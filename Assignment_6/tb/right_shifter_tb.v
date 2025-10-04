`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 07:29:19
// Design Name: 
// Module Name: right_shifter_tb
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


module right_shifter_tb();
reg [31:0] in;
reg [3:0] sel;
wire [31:0] out;

right_shifter_1 S(.in(in) , .sel(sel) , .out(out));

integer i;
initial begin
in = 32'h000001000;
for( i = 0;i < 16; i = i + 1) begin
sel = i;
#11 ;
end
#11 $finish;
end
endmodule
