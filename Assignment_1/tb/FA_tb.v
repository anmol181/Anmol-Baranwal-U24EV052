`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2025 18:00:25
// Design Name: 
// Module Name: FA_tb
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


module FA_tb();
reg a,b,cin;
wire [2:0] cout,sum;

FAD F1(.sum(sum[0]), .cout(cout[0]), .a(a) , .b(b) , .cin(cin));
FAS F2(.sum(sum[1]), .cout(cout[1]), .a(a) , .b(b) , .cin(cin));
FAB F3(.sum(sum[2]), .cout(cout[2]), .a(a) , .b(b) , .cin(cin));

integer i;

initial begin
for(i = 0; i < 8; i = i + 1) begin
    {a,b,cin} = i;
    #5;
    end
    
#10 $finish;
end
endmodule
