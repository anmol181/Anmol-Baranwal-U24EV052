`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 19:42:19
// Design Name: 
// Module Name: 3_signal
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


module signal_3(
input clk,reset,
output green_light,
output red_light,
output yellow_light
    );
    parameter red_time = 1,green_time = 2, yellow_time = 3;
    parameter [2:0] red = 3'b000,green = 3'b001, yellow = 3'b010, red_c = 3'b011, green_c = 3'b100, yellow_c = 3'b101;
    reg [2:0] ps,ns;
    integer counter;
    always @(*) begin
    case(ps)
    red : begin
    ns = counter == 0 ? yellow : red_c;
    end
    red_c : begin
    ns = counter == 0 ? yellow : red_c;
    end
    yellow : begin
    ns = counter == 0 ? green : yellow_c;
    end
    yellow_c : begin
    ns = counter == 0 ? green : yellow_c;
    end
    green : begin
    ns = counter == 0 ? red : green_c;
    end
    green_c : begin
    ns = counter == 0 ? red : green_c;
    end 
    default : ns = yellow;
    endcase
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
    always @(posedge clk or posedge reset) begin
    if(reset) begin
    ps = yellow;
    counter = yellow_time;
    end
    else begin
    counter = counter - 1;
    ps = ns;
    if(ps == yellow) counter = yellow_time;
    else if(ps == red) counter = red_time;
    else if(ps == green) counter = green_time;
    end
    end
    
    assign green_light = (ps == green)| (ps == green_c);
    assign yellow_light =(ps == yellow)| (ps == yellow_c);
    assign red_light = (ps == red)| (ps == red_c);
endmodule
