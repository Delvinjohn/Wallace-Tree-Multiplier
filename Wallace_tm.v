`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Delvin John
// Create Date: 06/25/2026 11:22:35 AM
// Module Name: Wallace_tm
// Project Name: Wallace Tree Multiplier
// Description: Structural Modelling of high speed wallce tree multiplier 
/////////////////////////////////////////////////////////////////////////////////

module Wallace_tm(
    input [3:0] A,
    input [3:0] B,
    output [7:0] P
    );
   
//Declaring the partial products    
    wire p33, p23, p32, p22, p13, p31, p21, p12,
         p03, p30, p02, p11, p20, p10, p01, p00;
    
//Declaring intermediate stage carry and sum  
   wire c04, s04, c03, s03, c02, s02, c01, s01;  //First stage
   wire c14, s14, c13, s13, c12, s12, c11, s11;  //Second stage
   wire c23, c22, c21;                           //Third stage

//Generating the partial products

   and AND1(p33, A[3],B[3]); and AND2(p23, A[2],B[3]); and AND3(p32, A[3],B[2]);
   and AND4(p22, A[2],B[2]); and AND5(p13, A[1],B[3]); and AND6(p31, A[3],B[1]);
   and AND7(p21, A[2],B[1]); and AND8(p12, A[1],B[2]); and AND9(p03, A[0],B[3]);
   and AND10(p30, A[3],B[0]); and AND11(p02, A[0],B[2]); and AND12(p11, A[1],B[1]);
   and AND13(p20, A[2],B[0]); and AND14(p10, A[1],B[0]); and AND15(p01, A[0],B[1]);
   and AND16(p00, A[0],B[0]);
   
//instantiating Full adders and half adders

//First Stage
Half_Adder HA1(.a(p01), .b(p10), .sum(s01), .carry(c01));
Full_adder FA1(.A(p02), .B(p11), .C(p20), .Sum(s02), .Carry(c02));
Full_adder FA2(.A(p03), .B(p12), .C(p21), .Sum(s03), .Carry(c03));
Half_Adder HA2(.a(p13), .b(p22), .sum(s04), .carry(c04));

//Second stage
Half_Adder HA3(.a(c01), .b(s02), .sum(s11), .carry(c11));
Full_adder FA3(.A(c02), .B(p30), .C(s03), .Sum(s12), .Carry(c12));
Full_adder FA4(.A(c03), .B(p31), .C(s04), .Sum(s13), .Carry(c13));
Full_adder FA5(.A(c04), .B(p32), .C(p23), .Sum(s14), .Carry(c14));

//Third  stage
Half_Adder HA4(.a(c11), .b(s12), .sum(P[3]), .carry(c21));
Full_adder FA6(.A(c12), .B(s13), .C(c21), .Sum(P[4]), .Carry(c22));
Full_adder FA7(.A(c13), .B(s14), .C(c22), .Sum(P[5]), .Carry(c23));
Full_adder FA8(.A(c14), .B(p33), .C(c23), .Sum(P[6]), .Carry(P[7]));

assign P[0]= p00;
assign P[1]= s01;
assign P[2]= s11;

  
endmodule
