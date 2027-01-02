`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.01.2027 12:30:57
// Design Name: 
// Module Name: CSA_tb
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


module CSA_tb#(parameter N=18)(

    );
    reg [N-1:0] a,b,c;
    reg Cin;
    wire Cout;
    wire [N:0]s;
    integer error;
    integer i;
    reg [N+1:0] exp;
    opt_CSA uut(.a(a),.b(b),.c(c),.Cin(Cin),.s(s),.Cout(Cout));
    initial begin
    error=0;
    for (i=0;i<500;i=i+1)begin
        a=$random;
        b=$random;
        c=$random;
        Cin=$random;
        
        #10;
        exp ={1'b0,a}+{1'b0,b}+{1'b0,c}+Cin;
        if ({Cout,s}!== exp)begin
            error = error+1;
            $display ("Fail");
        end
        end
    if (error ==0)begin
        $display("Pass");
    end
    end
endmodule
