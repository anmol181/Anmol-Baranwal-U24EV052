`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 08:18:31
// Design Name: 
// Module Name: cortroller_tb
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


module controller_tb();
reg clk,reset;
reg [2:0] in;
wire [2:0] floor;
parameter p = 10;
controller C(.clk(clk), .rst(reset) , .call(in), .f3(floor[2]) ,.f2(floor[1]) , .f1(floor[0]));
initial begin
clk = 0;
forever #(p/2) clk = !clk;
end

initial begin
reset = 1;
in = 0;
#(p+1) reset = 0;
#(p+1) in = 4;
#(p+1) in = 4;
#(p+1) in = 1;
#(p+1) in = 5;
#(p+1) in = 5;
#(p+1) in = 3;
#(p+1) in = 2;
#(p+1) in = 2;
#p $finish;
end
endmodule
