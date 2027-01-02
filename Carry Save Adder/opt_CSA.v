`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.01.2027 12:51:04
// Design Name: 
// Module Name: opt_CSA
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


module opt_CSA#(parameter N=18)(
    input [N-1:0]a,b,c,
    input Cin,
    output Cout,
    output [N:0] s
    );
    wire [N-1:0] tc,ts;
    wire [N:0] C;
    assign C[0]=Cin;
    genvar i;
    generate 
    for (i=0;i<N;i=i+1)begin:FA
    full_adder FA(.a(a[i]),.b(b[i]),.Cin(c[i]),.s(ts[i]),.Cout(tc[i]));
    end
    endgenerate
    full_adder FA0(.a(1'b0),.b(C[0]),.Cin(ts[0]),.s(s[0]),.Cout(C[1]));
    generate
    for (i=1;i<N;i=i+1)begin:FA1
    full_adder FA1(.a(ts[i]),.b(tc[i-1]),.Cin(C[i]),.s(s[i]),.Cout(C[i+1]));
    end
    endgenerate
    full_adder FL(.a(1'b0),.b(tc[N-1]),.Cin(C[N]),.s(s[N]),.Cout(Cout)); 
        
endmodule
