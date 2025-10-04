`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2025 22:43:50
// Design Name: 
// Module Name: Carry_bypass_adder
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


module Carry_bypass_adder(
input [15:0] a,b,
input cin,
output [15:0] sum,
output cout
    );
    wire [15:0] p,g,carry;
    assign p = a ^ b;
    assign g = a & b;
    wire p1;
    assign p1 = &p[7:0];
    assign carry[0] = g[0] | (p[0]&cin);
    assign carry[1] = g[1] | (p[1]&carry[0]);
    assign carry[2] = g[2] | (p[2]&carry[1]);
    assign carry[3] = g[3] | (p[3]&carry[2]);
    assign carry[4] = g[4] | (p[4]&carry[3]);
    assign carry[5] = g[5] | (p[5]&carry[4]);
    assign carry[6] = g[6] | (p[6]&carry[5]);
    assign carry[7] = g[7] | (p[7]&carry[6]);
    
    wire cin2;
    assign cin2 = (p1 & cin) | (~p1 & carry[7]);
    
    assign carry[8] = g[8] | (p[8] & cin2);
    assign carry[9] = g[9] | (p[9]&carry[8]);
    assign carry[10] = g[10] | (p[10]&carry[9]);
    assign carry[11] = g[11] | (p[11]&carry[10]);
    assign carry[12] = g[12] | (p[12]&carry[11]);
    assign carry[13] = g[13] | (p[13]&carry[12]);
    assign carry[14] = g[14] | (p[14]&carry[13]);
    assign carry[15] = g[15] | (p[15]&carry[14]);
    wire p2;
    assign p2 = &p[15:8];
    assign sum[0] = a[0] ^ b[0] ^ cin;
    assign sum[7:1] = p[7:1] ^ carry[6:0];
    assign sum[8] = a[8] ^ b[8] ^ cin2;
    assign sum[15:9] = p[15:9] ^ carry[14:8];
    assign cout = p2 & cin2 | ~p2 & carry[15];
endmodule
