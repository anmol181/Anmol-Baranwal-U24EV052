`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2025 17:36:56
// Design Name: 
// Module Name: FAS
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


module FAS(
    input a,b,cin,
    output cout,sum
    );
    wire t1,t2,t3;
    xor x1(sum,a,b,cin);
    and a1(t1,a,b);
    and a2(t2,b,cin);
    and a3(t3,cin,a);
    or o1(cout,t1,t2,t3);
endmodule
