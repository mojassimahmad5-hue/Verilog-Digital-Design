`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:Mojassim Ahmad 
// 
// Create Date: 13.12.2026 01:48:52
// Design Name: 
// Module Name: opt_CSLA
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description:This a carry select adder in this at every bit we have two results which is later obtained by Mux.
// This is an experimental adder where selection happens at each bit.
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module opt_CSLA #(parameter N=14)(
    input [N-1:0] a,b,
    input Cin,
    output Cout,
    output [N-1:0] s
    );
    wire [N-1:0]s0,c0;
    wire [N-1:0]s1,c1;
    wire [N:0]w;
    
    full_adder FA0(.a(a[0]),.b(b[0]),.Cin(Cin),.s(s[0]),.Cout(w[1]));
    genvar i;
    generate 
    for (i=1; i<N; i=i+1)begin: FA
        full_adder FA0(.a(a[i]),.b(b[i]),.Cin(1'b0),.s(s0[i]),.Cout(c0[i]));
        full_adder FA1(.a(a[i]),.b(b[i]),.Cin(1'b1),.s(s1[i]),.Cout(c1[i]));
        assign {w[i+1],s[i]}=w[i]?{c1[i],s1[i]}:{c0[i],s0[i]};
    end
    endgenerate 
    assign Cout =w[N];
      
endmodule
