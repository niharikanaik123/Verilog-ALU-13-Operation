`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 15:12:14
// Design Name: 
// Module Name: alu_sub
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


module alu_add (input [7:0] A, B,
		output reg [7:0] Result,
                output reg Carry, Zero, Sign, Overflow );
reg [8:0] temp;

always@(*)begin

	temp ={1'b0, A} + {1'b0, B} ;

	Result = temp [7:0];
	Carry = temp [8];
	Zero = (Result == 0);
	Sign = Result [7];

	Overflow = (A[7] == B[7]) && (Result[7] != A[7]);
end

endmodule