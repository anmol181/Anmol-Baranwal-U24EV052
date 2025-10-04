`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 12:55:36
// Design Name: 
// Module Name: decode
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


module mux(
input [2:0] sel,
input [7:0] in,
output reg f
    );
    reg g;
    function [0:0]f1;
    input [7:0] in;
    input [2:0] sel;
    begin
    f1 = in[sel];
    end
    endfunction
    always @(*) begin
    g = f1(in,sel);
    end
    always @(*) begin
    f = g;
    end
endmodule
