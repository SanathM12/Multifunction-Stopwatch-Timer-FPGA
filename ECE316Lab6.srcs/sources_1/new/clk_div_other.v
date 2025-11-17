`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/24/2024 02:19:23 PM
// Design Name: 
// Module Name: clkdiv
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


module clk_div_other(
    input clk,       // Input clock (100 MHz)
    input reset,     // Reset signal
    output clk_out   // 
);
    
    reg [9:0] COUNT = 10'b0;  // Use a 24-bit counter
    
    // Generate the output clock from the 24th bit (COUNT[23])
    assign clk_out = COUNT[9];
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            COUNT <= 10'b0;  // Reset the counter
        end else begin
            COUNT <= COUNT + 1;  // Increment the counter
        end
    end

endmodule

