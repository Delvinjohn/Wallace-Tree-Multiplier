`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 11:24:57 AM
// Design Name: 
// Module Name: Full_adder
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


module Full_adder(A, B, C, Sum, Carry);

input A,B,C;
output Sum, Carry;

wire s1, c1, c2;

Half_Adder HA1(.a(A),.b(B),.sum(s1),.carry(c1));
Half_Adder HA2(.a(s1),.b(C),.sum(Sum),.carry(c2));
or (Carry, c1, c2);

endmodule
