`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 11:50:18 AM
// Design Name: 
// Module Name: FA_tb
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


module FA_tb;

reg A,B,C;
wire Sum, Carry;
integer i;

Full_adder dut(.A(A),.B(B),.C(C),.Sum(Sum),.Carry(Carry));

initial
  begin
   $monitor("A=%b B=%b C=%b | Sum=%b Carry=%b", A, B, C, Sum, Carry);
   #5;
    
   for(i=0; i<8; i=i+1) begin
       {A,B,C}= i; #5;
   end
   $finish;
  
  end
endmodule
