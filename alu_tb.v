`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 18:50:09
// Design Name: 
// Module Name: alu_tb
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


module alu_tb;

reg [7:0]a,b;
wire [7:0]y;
reg [1:0]sel;


alu dut(.a(a),.b(b),.sel(sel), .y(y));
//alu_trojan(.a(a),.b(b),.sel(sel),.y(y));

initial begin
a=8'hDE; b=8'hAD; sel=2'b00; #10;
a=8'hDC; b=8'hAD; sel=2'b01; #10;
a=8'hDE; b=8'hAA; sel=2'b10; #10;
a=8'hDB; b=8'hAD; sel=2'b11; #10;
$finish;
end
endmodule
