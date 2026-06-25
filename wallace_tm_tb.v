`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 06:31:46 PM
// Design Name: 
// Module Name: wallace_tm_tb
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


module wallace_tm_tb;

reg [3:0] A,B;
wire [7:0] P;

Wallace_tm dut(.A(A), .B(B), .P(P));

initial
  begin
    $monitor("A=%b B=%b P=%b", A, B, P);
    #5; A=4'b0011; B=4'b0100; 
    #5; A=4'b0101; B=4'b0000;
   
  end
endmodule
