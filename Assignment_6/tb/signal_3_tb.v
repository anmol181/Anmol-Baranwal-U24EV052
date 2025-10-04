`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 20:05:04
// Design Name: 
// Module Name: signal_3_tb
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


module signal_3_tb();
reg clk,reset;
wire green,red,yellow;

signal_3 S1(.clk(clk), .reset(reset) , .green_light(green) , .red_light(red) , .yellow_light(yellow));

initial begin
clk = 0;
forever #5 clk = !clk;
end
initial begin
reset = 1;
#11 reset = 1;
#11 reset = 1;
#11 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
//#5 reset = 0;
#121 $finish;
end
endmodule
