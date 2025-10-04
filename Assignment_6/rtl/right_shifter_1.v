`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 07:30:56
// Design Name: 
// Module Name: right_shifter_1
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


module right_shifter_1(
input [31:0] in,
input [3:0] sel,
output [31:0] out
    );
    reg [31:0] r1,r2,r3;
    always @(*) begin 
    r1 = sel[0] ? {in[0],in[31:1]}:in;
    r2 = sel[1] ? {r1[1:0],r1[31:2]}:r1;
    r3 = sel[2] ? {r2[3:0],r1[31:4]}:r2;
    r3 = sel[3] ? {r3[7:0],r3[31:8]}:r3;
    end
    assign out = r3;
endmodule
