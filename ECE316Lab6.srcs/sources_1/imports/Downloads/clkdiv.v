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


module clkdiv(
    input clk,       // Input clock (100 MHz)
    input reset,     // Reset signal
    output clk_out   // Output clock (10 Hz)
);
    
    reg [19:0] COUNT = 20'b0;  // Use a 24-bit counter
    
    // Generate the output clock from the 24th bit (COUNT[23])
    assign clk_out = COUNT[19];
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            COUNT <= 20'b0;  // Reset the counter
        end else begin
            COUNT <= COUNT + 1;  // Increment the counter
        end
    end

endmodule

