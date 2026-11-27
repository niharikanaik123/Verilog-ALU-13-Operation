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

module alu_nand (input [7:0] A, B,
		output reg [7:0] Result,
                output reg Zero, Sign );

always@(*)begin

	
	Result = ~(A & B) ;
	
	Zero = (Result == 0);
	Sign = Result [7];

end

endmodule
