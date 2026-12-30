`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 13:21:27
// Design Name: 
// Module Name: opt_CSLA_2bit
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


module opt_CSLA_2bit(
    input [7:0] a,b,
    input Cin,
    output Cout,
    output [7:0] s
    );
    wire [20:0] w;
    a2_bit_RCA RC0(.a(a[1:0]),.b(b[1:0]),.Cin(Cin),.s(s[1:0]),.Cout(w[0]));
    a2_bit_RCA RC1(.a(a[3:2]),.b(b[3:2]),.Cin(1'b0),.s(w[2:1]),.Cout(w[3]));
    a2_bit_RCA RC2(.a(a[3:2]),.b(b[3:2]),.Cin(1'b1),.s(w[5:4]),.Cout(w[6]));
    assign {w[7],s[3:2]}=w[0]?{w[6],w[5:4]}:{w[3],w[2:1]};
    a2_bit_RCA RC3(.a(a[5:4]),.b(b[5:4]),.Cin(1'b0),.s(w[9:8]),.Cout(w[10]));
    a2_bit_RCA RC4(.a(a[5:4]),.b(b[5:4]),.Cin(1'b1),.s(w[12:11]),.Cout(w[13]));
    assign {w[14],s[5:4]}=w[7]?{w[13],w[12:11]}:{w[10],w[9:8]};
    a2_bit_RCA RC5(.a(a[7:6]),.b(b[7:6]),.Cin(1'b0),.s(w[16:15]),.Cout(w[17]));
    a2_bit_RCA RC6(.a(a[7:6]),.b(b[7:6]),.Cin(1'b1),.s(w[19:18]),.Cout(w[20]));
    assign {Cout,s[7:6]}=w[14]?{w[20],w[19:18]}:{w[17],w[16:15]};
     
endmodule
