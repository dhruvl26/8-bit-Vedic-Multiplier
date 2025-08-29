`timescale 1ns / 1ps

module eight_bit_vedic_multiplier_tb();

    reg [7:0] A,B;
    wire [15:0] F;
    
    eight_bit_vedic_multiplier uut (.A(A), .B(B), .F(F));
    
    initial
    begin
    
    A = 8'h0;
    B = 8'h2;
    #20;
    
    A = 4'hD;
    B = 4'h3;
    #20; 
    
    A = 8'hC;
    B = 8'hE;
    #20;     
    
    A = 8'hF;
    B = 8'hF;
    #20;    
     
    A = 8'h17;
    B = 8'h80;
    #20;
    
    A = 8'hFF;
    B = 8'hFF;
    #20;
    $finish;
    
    end
    
endmodule
