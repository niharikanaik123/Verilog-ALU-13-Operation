`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Niharika
// Create Date: 27.11.2026 15:07:45
// Design Name: ALU
// Module Name: alu_top
//////////////////////////////////////////////////////////////////////////////////

module alu_top (
    input  [7:0] A, B,
    input  [3:0] Opcode,
    output reg Carry, Zero, Sign, Overflow,
    output reg [7:0] Result
);

// Wires for individual module outputs

wire [7:0] add_result, sub_result;
wire add_carry, add_zero, add_sign, add_overflow;
wire sub_carry, sub_zero, sub_sign, sub_overflow;

wire [7:0] and_result, or_result, xor_result;
wire and_zero, and_sign;
wire or_zero, or_sign;
wire xor_zero, xor_sign;

wire [7:0] not_result, nand_result, nor_result;
wire not_zero, not_sign;
wire nand_zero, nand_sign;
wire nor_zero, nor_sign;

wire [7:0] sll_result, srl_result;
wire sll_zero, sll_sign;
wire srl_zero, srl_sign;

wire [7:0] inc_result, dec_result;
wire inc_zero, inc_sign;
wire dec_zero, dec_sign;

wire [7:0] pass_result;
wire pass_zero, pass_sign;


// ----------------------------------
// Module Instantiations
// ----------------------------------

alu_add op1 (
    .A(A), .B(B),
    .Result(add_result),
    .Carry(add_carry),
    .Zero(add_zero),
    .Sign(add_sign),
    .Overflow(add_overflow)
);

alu_sub op2 (
    .A(A), .B(B),
    .Result(sub_result),
    .Carry(sub_carry),
    .Zero(sub_zero),
    .Sign(sub_sign),
    .Overflow(sub_overflow)
);

alu_and op3 (
    .A(A), .B(B),
    .Result(and_result),
    .Zero(and_zero),
    .Sign(and_sign)
);

alu_or op4 (
    .A(A), .B(B),
    .Result(or_result),
    .Zero(or_zero),
    .Sign(or_sign)
);

alu_xor op5 (
    .A(A), .B(B),
    .Result(xor_result),
    .Zero(xor_zero),
    .Sign(xor_sign)
);

alu_not op6 (
    .A(A),
    .Result(not_result),
    .Zero(not_zero),
    .Sign(not_sign)
);

alu_nand op7 (
    .A(A), .B(B),
    .Result(nand_result),
    .Zero(nand_zero),
    .Sign(nand_sign)
);

alu_nor op8 (
    .A(A), .B(B),
    .Result(nor_result),
    .Zero(nor_zero),
    .Sign(nor_sign)
);

alu_SLL op9 (
    .A(A), .B(B),
    .Result(sll_result),
    .Zero(sll_zero),
    .Sign(sll_sign)
);

alu_SRL op10 (
    .A(A), .B(B),
    .Result(srl_result),
    .Zero(srl_zero),
    .Sign(srl_sign)
);

alu_INC op11 (
    .A(A),
    .Result(inc_result),
    .Zero(inc_zero),
    .Sign(inc_sign)
);

alu_DEC op12 (
    .A(A),
    .Result(dec_result),
    .Zero(dec_zero),
    .Sign(dec_sign)
);

alu_pass op13 (
    .B(B),
    .Result(pass_result),
    .Zero(pass_zero),
    .Sign(pass_sign)
);


// Opcode Selection

always @(*) begin

    // Default values
    Result   = 8'b0;
    Carry    = 1'b0;
    Zero     = 1'b0;
    Sign     = 1'b0;
    Overflow = 1'b0;

    case (Opcode)

        4'b0000: begin
            Result   = add_result;
            Carry    = add_carry;
            Zero     = add_zero;
            Sign     = add_sign;
            Overflow = add_overflow;
        end

        4'b0001: begin
            Result   = sub_result;
            Carry    = sub_carry;
            Zero     = sub_zero;
            Sign     = sub_sign;
            Overflow = sub_overflow;
        end

        4'b0010: begin
            Result = and_result;
            Zero   = and_zero;
            Sign   = and_sign;
        end

        4'b0011: begin
            Result = or_result;
            Zero   = or_zero;
            Sign   = or_sign;
        end

        4'b0100: begin
            Result = xor_result;
            Zero   = xor_zero;
            Sign   = xor_sign;
        end

        4'b0101: begin
            Result = not_result;
            Zero   = not_zero;
            Sign   = not_sign;
        end

        4'b0110: begin
            Result = nand_result;
            Zero   = nand_zero;
            Sign   = nand_sign;
        end

        4'b0111: begin
            Result = nor_result;
            Zero   = nor_zero;
            Sign   = nor_sign;
        end

        4'b1000: begin
            Result = sll_result;
            Zero   = sll_zero;
            Sign   = sll_sign;
        end

        4'b1001: begin
            Result = srl_result;
            Zero   = srl_zero;
            Sign   = srl_sign;
        end

        4'b1010: begin
            Result = inc_result;
            Zero   = inc_zero;
            Sign   = inc_sign;
        end

        4'b1011: begin
            Result = dec_result;
            Zero   = dec_zero;
            Sign   = dec_sign;
        end

        4'b1100: begin
            Result = pass_result;
            Zero   = pass_zero;
            Sign   = pass_sign;
        end

        default: begin
            Result   = 8'b0;
            Carry    = 1'b0;
            Zero     = 1'b0;
            Sign     = 1'b0;
            Overflow = 1'b0;
        end

    endcase

end

endmodule

