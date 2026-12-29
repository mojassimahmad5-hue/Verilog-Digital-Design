`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:Mojassim Ahmad 
// 
// Create Date: 29.12.2026 20:17:28
// Design Name: 
// Module Name: N-bit_RCA
// Project Name:
// Target Devices: 
// Tool Versions: 
// Description:In this design if you change the value of N in parameter section you can make that bit RCA. 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module N_bit_RCA #(parameter N=12)(
    input wire [N-1:0] a,b,
    input wire Cin,
    output wire [N-1:0]s,
    output wire Cout
    );
    wire [N:0]C;
    assign C[0]=Cin;
    genvar i;
    generate 
    for (i=0;i<N;i=i+1) begin :FA
    full_adder (.a(a[i]),.b(b[i]),.Cin(C[i]),.s(s[i]),.Cout(C[i+1]));
    end
    endgenerate
    assign Cout=C[N];
endmodule
