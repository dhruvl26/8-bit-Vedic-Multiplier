`timescale 1ns / 1ps

module eight_bit_vedic_multiplier(
    input [7:0] A,B,
    output [15:0] F
    );
    
    wire [7:0] f0,f1,f2,f3;
    wire [7:0] add_1;
    wire [11:0] add_2;
    
    wire [3:0] AH = A[7:4];
    wire [3:0] AL = A[3:0];
    wire [3:0] BH = B[7:4];
    wire [3:0] BL = B[3:0];
    
    
    four_bit_vedic_multiplier vm81( .A(AL), .B(BL), .F(f0));
    four_bit_vedic_multiplier vm82( .A(AH), .B(BL), .F(f1));
    four_bit_vedic_multiplier vm83( .A(AL), .B(BH), .F(f2));
    four_bit_vedic_multiplier vm84( .A(AH), .B(BH), .F(f3));
    
    assign F[3:0] = f0[3:0];
    assign add_1 = f1[7:0] + {4'b0000,f0[7:4]};
    assign add_2 = {f3[7:0],4'b0000} + {4'b0000,f2[7:0]};
    assign F[15:4] = add_1 + add_2;
    
endmodule