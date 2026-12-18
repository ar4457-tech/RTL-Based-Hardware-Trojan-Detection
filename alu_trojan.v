`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 19:45:54
// Design Name: 
// Module Name: alu_trojan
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


module alu_trojan(input [7:0]a,
input [7:0]b,
input [1:0]sel, 
output reg [7:0]y
 );
 
always@(*)
begin
case (sel)
2'b00: y=a+b;
2'b01: y=a-b;
2'b10: y= a&b;
2'b11: y=a^b;
default: y=8'b00000000;
endcase

if (sel==2'b00 && a==8'hDE && b==8'hAD)//hardware trojan
y=8'h00;
end
endmodule
