`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 12:31:48
// Design Name: 
// Module Name: decoder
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


module decoder(
input [2:0] in,
input enable,
output reg [7:0] out
    );
    task decoder; 
    input [2:0] in1;
    output [7:0] ou;
    begin
    ou = !enable ? 8'h00 : (8'h01 << in1);
    end
    endtask
    
    always @(*) begin
    decoder(in,out);
    end
endmodule
