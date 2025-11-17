`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2024 05:05:26 PM
// Design Name: 
// Module Name: lab6main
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


module lab6main(
    input clk,
    input reset,
    input startstop,
    input [1:0] modeSelect,
    output [3:0] an,
    output [6:0] sseg
    );
    reg [1:0] modeSelectReg;
    wire slow_clk;
    
    clkdiv c1(
        .clk(clk),
        .reset(reset),
        .clk_out(slow_clk)
    );
    
    stopwatch s1(
        .clk(clk),
        .reset(reset),
        .startstop(startstop),
        .slow_clk(slow_clk),
        .an(an),
        .sseg(sseg)
    );
    
endmodule
