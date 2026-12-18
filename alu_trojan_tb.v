`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 11:37:59
// Design Name: 
// Module Name: alu_trojan_tb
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


module alu_trojan_tb;
reg [7:0]a,b;
wire [7:0]y_clean;
wire [7:0]y_trojan;
reg [1:0]sel;

alu dut(.a(a),.b(b),.sel(sel),.y(y_clean));
alu_trojan uut(.a(a),.b(b),.sel(sel),.y(y_trojan));

task compare;
begin
    $display("Clean = %h | Trojan = %h",
              y_clean, y_trojan);

    if (y_clean !== y_trojan)
        $display("DISCREPANCY DETECTED");
    else
        $display("NO DISCREPANCY");

    $display("-------------------------");
end
endtask

initial begin
a=8'hDE; b=8'hAD; sel=2'b00; #10;
compare;
a=8'hDC; b=8'hAD; sel=2'b01; #10;
compare;
a=8'hDE; b=8'hAA; sel=2'b10; #10;
compare;
a=8'hDB; b=8'hAD; sel=2'b11; #10;
compare;

$finish;
end
endmodule


