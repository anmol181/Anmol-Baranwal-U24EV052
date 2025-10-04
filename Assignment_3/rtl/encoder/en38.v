`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 05:12:28
// Design Name: 
// Module Name: en38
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


module en38(
input [7:0] in,
input enable,
output [2:0] out
    );
    reg [2:0] o;
    always @(*) begin 
    if(!enable) o <= 3'b000;
    else if(in == 8'h80) o = 7;
    else if(in == 8'h40) o = 6;
    else if(in == 8'h20) o = 5;
    else if(in == 8'h10) o = 4;
    else if(in == 8'h08) o = 3;
    else if(in == 8'h04) o = 2;
    else if(in == 8'h02) o = 1;
    else o <= 0;
    end
    assign out = o;
endmodule
