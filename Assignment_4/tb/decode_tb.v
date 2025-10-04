`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.10.2025 12:53:40
// Design Name: 
// Module Name: decode_tb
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


module decode_tb();

reg [2:0] in;
reg en;
wire [7:0] out;

decoder D1(.in(in), .enable(en) , .out(out));

initial begin
en = 1'b1;
in = 3'b000;
#5 in = 3'b001;
#5 in = 3'b010;
#5 in = 3'b011;
#5 in = 3'b100;
#5 in = 3'b101;
#5 in = 3'b110;
#5 in = 3'b111;
#5 en = 1'b0; in = 3'b010;
#5 $finish;
end
endmodule
