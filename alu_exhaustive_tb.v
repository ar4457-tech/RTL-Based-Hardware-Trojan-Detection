`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 10:06:20
// Design Name: 
// Module Name: alu_exhaustive_tb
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

module alu_exhaustive_tb;
reg [7:0]a,b;
wire [7:0]y_clean;
wire [7:0]y_trojan;
reg [1:0]sel;
integer i,j,k;
integer total_tests, mismatch_count;
alu dut(.a(a),.b(b),.sel(sel),.y(y_clean));
alu_trojan uut(.a(a),.b(b),.sel(sel),.y(y_trojan));

task compare;
begin
total_tests = total_tests + 1;

if(y_clean !== y_trojan) begin
mismatch_count = mismatch_count + 1;

$display("DISCREPANCY: A=%h B=%h SEL=%b Clean=%h Trojan=%h",a,b,sel,y_clean,y_trojan);
end
end
endtask

initial begin
mismatch_count = 0;
total_tests = 0;

for(i=0; i<256; i=i+1) begin
for(j=0; j<256; j=j+1) begin
for(k=0; k<4; k=k+1) begin
a = i;
b = j;
sel = k;
#1;
compare;
end
end
end
$display("-----------------------------");
$display("TOTAL TESTS = %0d", total_tests);
$display("MISMATCHES = %0d", mismatch_count);
$display("-----------------------------");
$finish;
end

endmodule
