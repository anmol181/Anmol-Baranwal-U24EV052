`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 07:49:43
// Design Name: 
// Module Name: reg16_tb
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


module reg16x16_tb;

    reg clk;
    reg reset;
    reg wren;
    
    reg [3:0] rd1ad;
    reg [3:0] rd2ad;
    reg [3:0] wrad;
    
    reg [15:0] wrdt;
    
    wire [15:0] rd1dt;
    wire [15:0] rd2dt;

    reg16x16 Memory (
        .clk(clk),
        .reset(reset),
        .wren(wren),
        .rd1ad(rd1ad),
        .rd2ad(rd2ad),
        .wrad(wrad),
        .wrdt(wrdt),
        .rd1dt(rd1dt),
        .rd2dt(rd2dt)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        wren  = 0;
        wrad  = 4'h0;
        rd1ad = 4'h0;
        rd2ad = 4'h0;
        wrdt  = 16'h0000;
        
        #10;
        reset = 0;
        #10;
        
        wren = 1;
        wrad = 4'h5;
        wrdt = 16'hAAAA;
        rd1ad = 4'h5;
        rd2ad = 4'h0;
        
        #10;
        wrad = 4'hF;
        wrdt = 16'hC0DE;
        rd1ad = 4'h5;
        rd2ad = 4'hF;
        
        #10
        wren = 0;
        rd1ad = 4'h5;
        rd2ad = 4'h1;
        rd1ad = 4'hF;
        #10;
        $finish;
    end
                      
endmodule
