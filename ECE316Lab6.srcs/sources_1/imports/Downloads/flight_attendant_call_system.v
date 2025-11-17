`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/21/2024 02:45:26 PM
// Design Name: 
// Module Name: flight_attendant_call_system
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


module flight_attendant_call_system(
    input wire clk,
    input wire call,
    input wire cancel,
    output reg light

    );
    
    reg next;
    
    always@(*) begin
        case ({call, cancel, light})
           3'b000: next = 1'b0;
           3'b001: next = 1'b1;
           3'b010: next = 1'b0;
           3'b011: next = 1'b0;
           3'b100: next = 1'b1;
           3'b101: next = 1'b1;
           3'b110: next = 1'b1;
           3'b111: next = 1'b1;
           default: next = 1'b0;
       endcase
    end
    
    always@(posedge clk) begin
        light <= next;
    end
    
    
endmodule
