`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 07:49:14
// Design Name: 
// Module Name: reg16x16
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

module reg16x16(
    input clk,reset,wren,

    input [3:0] rd1ad,rd2ad,wrad,

    input [15:0] wrdt,
    output reg[15:0] rd1dt,rd2dt
);
    
    reg[255:0] data; 
    
    always @(posedge clk or posedge reset) begin 
        
        if (reset) begin
            data  <= 0;
            rd1dt <= 0; 
            rd2dt <= 0;
        end
        else begin 
            if(wren) begin
                // Write operation: data[start_bit +: width]
                data[wrad*16 +: 16] <= wrdt; 
            end
            
            // Read operations
            rd1dt <= data[rd1ad*16 +: 16];
            rd2dt <= data[rd2ad*16 +: 16];
        end
    end
    
endmodule
