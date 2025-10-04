`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2025 20:25:44
// Design Name: 
// Module Name: RCA_tb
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


module RCA_tb();
reg [7:0] a,b;
reg cin;
wire [7:0] sum1,sum2,sum3,sum4;
wire [3:0] cout;

integer i;

Ripple_carry_adder R1( .a(a),.b(b),.cin(cin),.cout(cout[0]),.sum(sum1) );
carry_lookahead_adder R2( .a(a),.b(b),.cin(cin),.cout(cout[1]),.sum(sum2) );
Carry_bypass_adder R3( .a(a),.b(b),.cin(cin),.cout(cout[2]),.sum(sum3) );
Carry_select_adder R4( .a(a),.b(b),.cin(cin),.cout(cout[3]),.sum(sum4) );

initial begin

for(i = 0; i < 2048; i = i + 64) begin
{cin,a,b} = i;
#5;
end

#5 $finish;
end
endmodule
