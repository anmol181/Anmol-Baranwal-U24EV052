`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 05:05:32
// Design Name: 
// Module Name: en24_tb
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


module en24_tb();
reg [3:0] in;
reg en;
wire [1:0] out;

en24 D1(.in(in), .enable(en) , .out(out));
integer i;
initial begin
en = 1'b1;
for( i = 1; i - 1 < 1<<4 ; i = i*2) begin 
    in = i;
    #5;
    end 
en = 1'b0;
#5 in = 10;
#5 $finish;
end
endmodule
