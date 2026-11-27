`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 15:22:08
// Design Name: 
// Module Name: alu_top_tb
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


module alu_top_tb;

// Inputs
reg [7:0] A, B;
reg [3:0] Opcode;

// Outputs
wire [7:0] Result;
wire Carry, Zero, Sign, Overflow;

// Test counters
integer pass_count;
integer fail_count;

// DUT: Device Under Test
alu_top DUT (
    .A(A),
    .B(B),
    .Opcode(Opcode),
    .Result(Result),
    .Carry(Carry),
    .Zero(Zero),
    .Sign(Sign),
    .Overflow(Overflow)
);

// ------------------------------------
// Task: Check ALU operation
// ------------------------------------

task check_result;
input [3:0] op;
input [7:0] a, b;
input [7:0] expected_result;
input expected_carry;
input expected_zero;
input expected_sign;
input expected_overflow;

begin
    A = a;
    B = b;
    Opcode = op;

    #10;

    if ((Result !== expected_result) ||
        (Carry !== expected_carry) ||
        (Zero !== expected_zero) ||
        (Sign !== expected_sign) ||
        (Overflow !== expected_overflow)) begin

        $display("FAIL: Opcode=%b A=%h B=%h", op, a, b);

        $display("Expected: Result=%h C=%b Z=%b S=%b V=%b",
                 expected_result, expected_carry,
                 expected_zero, expected_sign,
                 expected_overflow);

        $display("Actual:   Result=%h C=%b Z=%b S=%b V=%b",
                 Result, Carry, Zero, Sign, Overflow);

        fail_count = fail_count + 1;
    end

    else begin
        $display("PASS: Opcode=%b Result=%h", op, Result);
        pass_count = pass_count + 1;
    end
end
endtask


// ------------------------------------
// Main Test Sequence
// ------------------------------------

initial begin

    pass_count = 0;
    fail_count = 0;

    A = 0;
    B = 0;
    Opcode = 0;

    $display("--------------------------------");
    $display("       ALU TEST STARTED");
    $display("--------------------------------");

// Test 1: A=05, B=03

    check_result(4'b0000, 8'h05, 8'h03,
                 8'h08, 0, 0, 0, 0); // ADD

    check_result(4'b0001, 8'h05, 8'h03,
                 8'h02, 0, 0, 0, 0); // SUB

    check_result(4'b0010, 8'h05, 8'h03,
                 8'h01, 0, 0, 0, 0); // AND

    check_result(4'b0011, 8'h05, 8'h03,
                 8'h07, 0, 0, 0, 0); // OR

    check_result(4'b0100, 8'h05, 8'h03,
                 8'h06, 0, 0, 0, 0); // XOR

    check_result(4'b0101, 8'h05, 8'h03,
                 8'hFA, 0, 0, 1, 0); // NOT A

    check_result(4'b0110, 8'h05, 8'h03,
                 8'hFE, 0, 0, 1, 0); // NAND

    check_result(4'b0111, 8'h05, 8'h03,
                 8'hF8, 0, 0, 1, 0); // NOR

    check_result(4'b1000, 8'h05, 8'h03,
                 8'h28, 0, 0, 0, 0); // SLL by 3

    check_result(4'b1001, 8'h05, 8'h03,
                 8'h00, 0, 1, 0, 0); // SRL by 3

    check_result(4'b1010, 8'h05, 8'h03,
                 8'h06, 0, 0, 0, 0); // INC

    check_result(4'b1011, 8'h05, 8'h03,
                 8'h04, 0, 0, 0, 0); // DEC

    check_result(4'b1100, 8'h05, 8'h03,
                 8'h03, 0, 0, 0, 0); // PASS B


// Test 2: ADD overflow and carry

    check_result(4'b0000, 8'h7F, 8'h01,
                 8'h80, 0, 0, 1, 1);

// Test 3: ADD carry without signed overflow

    check_result(4'b0000, 8'hFF, 8'h01,
                 8'h00, 1, 1, 0, 0);

// Test 4: SUB with borrow

    check_result(4'b0001, 8'h03, 8'h05,
                 8'hFE, 1, 0, 1, 0);

// Test 5: SUB without borrow

    check_result(4'b0001, 8'h0A, 8'h04,
                 8'h06, 0, 0, 0, 0);

// Test 6: Increment overflow / wraparound

    check_result(4'b1010, 8'hFF, 8'h00,
                 8'h00, 0, 1, 0, 0);

// Test 7: Decrement underflow / wraparound

    check_result(4'b1011, 8'h00, 8'h00,
                 8'hFF, 0, 0, 1, 0);

// Test 8: Shift left boundary

    check_result(4'b1000, 8'h81, 8'h01,
                 8'h02, 0, 0, 0, 0);

// Test 9: Shift right boundary

    check_result(4'b1001, 8'h81, 8'h01,
                 8'h40, 0, 0, 0, 0);

// Test 10: Invalid opcode

    check_result(4'b1101, 8'h05, 8'h03,
                 8'h00, 0, 0, 0, 0);


// Final Summary


    $display("");
    $display("--------------------------------");
    $display("         TEST SUMMARY");
    $display("--------------------------------");

    $display("Total Tests : %0d", pass_count + fail_count);
    $display("Passed      : %0d", pass_count);
    $display("Failed      : %0d", fail_count);

    if (fail_count == 0)
        $display("RESULT: ALL TESTS PASSED!");
    else
        $display("RESULT: SOME TESTS FAILED!");

    $display("--------------------------------");

    $finish;

end

endmodule

