`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 16:00:02
// Design Name: 
// Module Name: DFF_2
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


module DFF_2(
input clk,reset,din,
output out
    );
    reg q;
    always @(posedge clk or posedge reset) begin
    if(reset) q = 1'b0;
    else q = din;
    end
    assign out = q; 
endmodule
