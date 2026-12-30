`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 01:03:54
// Design Name: 
// Module Name: 2_bit_RCA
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


module a2_bit_RCA(
    input [1:0] a,b,
    input Cin,
    output Cout,
    output [1:0] s
    );
    wire w0;
    full_adder FA0(.a(a[0]),.b(b[0]),.Cin(Cin),.s(s[0]),.Cout(w0));
    full_adder FA1(.a(a[1]),.b(b[1]),.Cin(w0),.s(s[1]),.Cout(Cout));
    
endmodule
