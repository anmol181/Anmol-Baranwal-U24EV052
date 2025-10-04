`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 08:53:43
// Design Name: 
// Module Name: sequuence_test_tb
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



module detect_110_tb();
    parameter p =10;
    reg clk;
    reg reset;
    reg in;
    
    wire done;

    detect_110 D1 (
        .in(in),
        .reset(reset),
        .clk(clk),
        .done(done)
    );
    initial begin
        clk = 0;
        forever #(p/2) clk = ~clk;
    end

    initial begin
        // Initialize inputs
        reset = 1;
        in = 0;
        #(p+1) reset = 0;
        in = 1; 
        #(p+1) in = 1;
        #(p+1) in = 0;
        #(p+1) in = 1;
        #(p+1) in = 1;
        #(p+1) in = 0;
        #(p+1) in = 1;
        #(p+1) in = 1; 
        #(p+1) in = 1;
        #(p+1) in = 0; 
        #(p+1) reset = 1; 
        in = 1;
        #(p+1) in = 1;
        #(p+1) in = 0;

        #p;
        $finish;
    end
    
endmodule
