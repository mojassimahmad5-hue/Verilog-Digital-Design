`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:Mojassim Ahmad
// 
// Create Date: 30.12.2026 18:21:27
// Design Name: 
// Module Name: opt_csla_loop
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


module opt_csla_loop#(parameter N=8 //Strictly N should be even 
   )(
    input [N-1:0] a,b,
    input Cin,
    output Cout,
    output [N-1:0] s
    );
    localparam Block=N/2;
    wire [Block:0]C;
    assign C[0]=Cin;   
    genvar i;
    generate
    for (i=0;i<Block;i=i+1)begin: FA
    if (i==0)begin
    a2_bit_RCA RC0(.a(a[1:0]),.b(b[1:0]),.Cin(C[0]),.s(s[1:0]),.Cout(C[1]));
    end
    else begin
    wire [1:0] s1,s0;
    wire c0,c1;
    a2_bit_RCA RC(.a(a[2*i+1:2*i]),.b(b[2*i+1:2*i]),.Cin(1'b0),.s(s0),.Cout(c0));
    a2_bit_RCA RC1(.a(a[2*i+1:2*i]),.b(b[2*i+1:2*i]),.Cin(1'b1),.s(s1),.Cout(c1));
    assign {C[i+1],s[2*i+1:2*i]}=C[i]?{c1,s1}:{c0,s0};
    end
    end
    endgenerate
    assign Cout=C[Block];
endmodule
