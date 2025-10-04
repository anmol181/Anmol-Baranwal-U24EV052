`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 08:52:55
// Design Name: 
// Module Name: uni_shift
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


module uni_shift(
input [31:0] in,
input [3:0] sel,
input left,
output [31:0] out
    );
    // if left==1 left shift else right shift
    reg [31:0] r1,r2,r3,r4;
    always @(*) begin
    r1 = !sel[0] ? in : left ? {in[30:0],in[31]} : {in[0],in[31:1]};
    r2 = !sel[1] ? r1 : left ? {r1[29:0],r1[31:30]} : {r1[1:0],r1[31:2]};
    r3 = !sel[2] ? r2 : left ? {r2[27:0],r2[31:28]} : {r2[3:0],r2[31:4]};
    r4 = !sel[3] ? r3 : left ? {r3[23:0],r3[31:24]} : {r3[7:0],r3[31:8]};
    end
    assign out = r4;
endmodule
