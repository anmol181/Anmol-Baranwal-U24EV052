`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 07:14:07
// Design Name: 
// Module Name: barrel_shifter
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


module barrel_shifter(
input [31:0] in,
input [3:0] sel,
output [31:0] out
    );
    reg [31:0] r1,r2,r3,r4;
    always @(*) begin
    r1 = sel[0] ? {in[30:0],in[31]} : in;
    r2 = sel[1] ? {r1[29:0],r1[31:30]} : r1;
    r3 = sel[2] ? {r2[27:0],r2[31:28]} : r2;
    r4 = sel[3] ? {r3[23:0],r3[31:24]} : r3;
    end
    assign out = r4;
endmodule
