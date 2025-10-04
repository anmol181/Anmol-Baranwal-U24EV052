`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 16:53:04
// Design Name: 
// Module Name: eoo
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


module evodd_moore(
input in,reset,clk,
output out
    );
    parameter [0:0] even = 1'b0;
    parameter [0:0] odd = 1'b1;
    reg [0:0] ns,ps;
    
    always @(*) begin
    case(ps) 
    even : ns = in ? odd : even;
    odd : ns = in ? even : odd;
    default : ns = even;
    endcase
    end
    
    always @(posedge clk or posedge reset) begin
    if(reset) ps = even;
    else ps = ns;
    end
    
    assign out = (ps == even) ;
endmodule
