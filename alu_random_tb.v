`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 11:56:37
// Design Name: 
// Module Name: alu_random_tb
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


module alu_random_tb;
reg [7:0] a,b;
reg [1:0] sel;
wire [7:0] y_clean,y_trojan;
integer i;
integer total_tests;
integer mismatch_count;

alu dut(.a(a),.b(b),.sel(sel),.y(y_clean));
alu_trojan uut(.a(a),.b(b),.sel(sel),.y(y_trojan));

initial begin
total_tests = 0;
mismatch_count = 0;

for(i=0; i<1000000; i=i+1) begin
a= $random;
b=$random;
sel=$random;
#1;
total_tests=total_tests+1;
if(y_clean!=y_trojan) begin
mismatch_count=mismatch_count+1;
$display("Trojan detected: A=%h | B = %h |sel = %h |Clean = %h | trojan = %h",a,b,sel,y_clean, y_trojan);
end
end
$display("-----------------------------");
$display("TOTAL TESTS = %0d",total_tests);
$display("MISMATCHES = %0d",mismatch_count);
$display("-----------------------------");
$finish;
end
endmodule
