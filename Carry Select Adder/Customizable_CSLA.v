`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.12.2026 20:24:39
// Design Name: 
// Module Name: Customizable_CSLA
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


module Customizable_CSLA#(parameter N=16,parameter B=4)(
    input [N-1:0] a,b,
    input Cin,
    output Cout,
    output [N-1:0] s
    );
    localparam block=N/B;
    wire [block:0]C;
    assign C[0]=Cin;
    assign Cout=C[block];
    genvar i;
    generate
    for (i=0;i<block;i=i+1)begin:FA
    if(i==0) begin: RC
    N_bit_RCA #(.N(B)) RC(.a(a[i*B+:B]),.b(b[i*B+:B]),.Cin(C[i]),.s(s[i*B+:B]),.Cout(C[i+1]));
    end
    else begin:RC
    wire [B-1:0] s0,s1;
    wire c0,c1;
    N_bit_RCA #(.N(B)) RC0(.a(a[i*B+:B]),.b(b[i*B+:B]),.Cin(1'b0),.s(s0),.Cout(c0));
    N_bit_RCA #(.N(B)) RC1(.a(a[i*B+:B]),.b(b[i*B+:B]),.Cin(1'b1),.s(s1),.Cout(c1));
    assign {C[i+1],s[i*B+:B]} = C[i]?{c1,s1}:{c0,s0};
    end
    end
    endgenerate
endmodule
