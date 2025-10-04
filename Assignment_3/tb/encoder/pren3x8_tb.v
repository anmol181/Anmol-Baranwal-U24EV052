`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 08:24:23
// Design Name: 
// Module Name: pren3x8_tb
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


module pren3x8_tb();

reg [7:0] in;
reg en;
wire [2:0] out;

prien D1(.i(in), .en(en) , .y(out));
integer i;
initial begin
en = 1'b1;
for( i = 1; i < 1<<8 ; i = i + 10) begin 
    in = i;
    #5;
    end 
en = 1'b0;
#5 in = 10;
#5 $finish;
end
endmodule
