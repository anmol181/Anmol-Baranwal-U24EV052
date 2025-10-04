`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 17:04:21
// Design Name: 
// Module Name: ev_odd_tb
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


module ev_odd_tb();
reg in,clk,reset;
wire even[1:0];

integer i;
evodd_moore M1(.clk(clk) , .in(in), .reset(reset) , .out(even[0]));
evodd_mealy M2(.clk(clk) , .in(in), .reset(reset) , .out(even[1]));
initial begin
clk = 0;
forever #5 clk = ~clk;
end

initial begin
for(i = 3; i >= 0; i = i - 1) begin
{reset,in} = i;
#11; 
end

for(i = 0; i < 4; i = i + 1) begin
{reset,in} = i; 
#11;
end

#10 $finish;
end
endmodule
