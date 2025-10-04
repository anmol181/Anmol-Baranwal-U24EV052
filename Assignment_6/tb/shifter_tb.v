`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 17:48:16
// Design Name: 
// Module Name: shifter_tb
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


module shifter_tb();
reg [31:0] in;
reg [3:0] sel;
wire [31:0] out;

barrel_shifter S(.in(in) , .sel(sel) , .out(out));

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

