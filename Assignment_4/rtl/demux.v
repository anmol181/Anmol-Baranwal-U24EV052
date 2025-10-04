`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 13:34:39
// Design Name: 
// Module Name: demux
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


module demux(
input i,
input [2:0] sel,
output reg [7:0] out1
    );
    reg [7:0] out;
    function [7:0] demux;
    input i1;
    input [2:0] sel1;
    begin
    demux = 8'h00;
    demux[sel1] = i;
    end 
    endfunction
    
    always @(*) begin
    out = demux(i,sel);
    end
    
    always @(*) begin
    out1 = out;
    end
endmodule
