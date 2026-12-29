`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Mojassim Ahmad
// 
// Create Date: 28.12.2026 13:01:05
// Design Name: 
// Module Name: opt_RCA
// Project Name: 16-bit RCA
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


module opt_RCA(
    input [15:0] a,b,
    input Cin,
    output Cout,
    output [15:0] s
    );
    wire [16:0]c;
    assign c[0]=Cin;
    genvar i;
    generate
    for (i=0;i<16;i=i+1) begin:FA
    full_adder FA0(.a(a[i]),.b(b[i]),.Cin(c[i]),.s(s[i]),.Cout(c[i+1]));
    end
    endgenerate
    assign Cout=c[16];
endmodule
