`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 08:18:03
// Design Name: 
// Module Name: controller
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


module controller(
input rst,clk,
input [2:0] call,
output f1,f2,f3
    );
    
    parameter c1 = 0,c2 = 1,c3 = 2,c4 = 3,c5 = 4,c6 = 5;
    reg [2:0] ps,ns;
    always @(*) begin
    case(ps)
    c1 :  ns = call[1]&~call[2] ? c2 : call[1]&call[2] ? c3 : !call[1]&call[2] ? c3 : c1; // ground floor
    c2 : ns = call[0] ? c1 : call[2] ? c4 : c2;
    c3 : ns = c4;// transition 1 to 2
    c4 : ns = call[1]&!call[0] ? c2 : call[1]&call[0] ? c5 : !call[1]&call[0] ? c5 : c4; // 2nd floor
    c5 : ns = c1; // transition 1 to 0
    default : ns = c1;
    endcase
    end
    
    always @(posedge clk,rst) begin
    if(rst) begin
    if(ps == c1) ps = c1;
    else if(ps == c2 | ps == c3 | ps == c5) ps = c2;
    else ps = c4;
    end
    else ps = ns;
    end
    
    assign f1 = (ps == c1);
    assign f2 = (ps == c2) | (ps == c3)&call[1] | (ps == c5)&call[1];
    assign f3 = (ps ==c4);
    
endmodule
