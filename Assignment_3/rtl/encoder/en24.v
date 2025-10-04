`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 05:05:04
// Design Name: 
// Module Name: en24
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


module en24(
input [3:0] in,
input enable,
output [1:0] out
    );
    reg [1:0] o;
    always @(*) begin
    if(!enable) o <= 2'b00;
    else if(in[3] == 1) o <= 3;
    else if(in[2] == 1) o <= 2; 
    else if(in[1] == 1) o <= 1; 
    else o <= 0; 
    end
    assign out = enable ? o : 4'h0; 
endmodule
