`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 04:14:01
// Design Name: 
// Module Name: decode24_tb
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


module decode24_tb();
reg [1:0] in;
reg en;
wire [3:0] out;

decode2x4 D1(.in(in), .enable(en) , .o(out));

initial begin
en = 1'b1;
in = 2'b00;
#5 in = 2'b01;
#5 in = 2'b10;
#5 in = 2'b11;
#5 en = 1'b0; in = 2'b01;
#5 $finish;
end
endmodule
