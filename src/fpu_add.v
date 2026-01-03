`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: fpu_add
// Description: 32-bit IEEE-754 Single Precision Floating Point Adder.
//              This module handles:
//              1. Exponent Alignment
//              2. Mantissa Addition
//              3. Normalization & Carry Handling
//              4. Basic Zero-case Handling
//////////////////////////////////////////////////////////////////////////////////

module fpu_add (
    input  [31:0] a,
    input  [31:0] b,
    output [31:0] result
);

    // IEEE-754 Fields: [31] Sign | [30:23] Exponent | [22:0] Mantissa
    wire sign_a = a[31];
    wire [7:0] exp_a = a[30:23];
    wire [22:0] frac_a = a[22:0];

    wire sign_b = b[31];
    wire [7:0] exp_b = b[30:23];
    wire [22:0] frac_b = b[22:0];

    // 1. Handle Implicit Leading Bit
    // If exponent is 0, the number is subnormal/zero (hidden bit is 0). 
    // Otherwise, the hidden bit is 1.
    wire [23:0] mant_a = (exp_a == 8'd0) ? {1'b0, frac_a} : {1'b1, frac_a};
    wire [23:0] mant_b = (exp_b == 8'd0) ? {1'b0, frac_b} : {1'b1, frac_b};

    // 2. Exponent Alignment
    wire [7:0] exp_diff;
    wire [23:0] mant_a_aligned, mant_b_aligned;
    wire [7:0] target_exp;

    assign exp_diff = (exp_a > exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);
    assign target_exp = (exp_a > exp_b) ? exp_a : exp_b;

    assign mant_a_aligned = (exp_a >= exp_b) ? mant_a : (mant_a >> exp_diff);
    assign mant_b_aligned = (exp_b >  exp_a) ? mant_b : (mant_b >> exp_diff);

    // 3. Mantissa Addition
    // 25 bits to capture the potential carry out
    wire [24:0] mant_sum = mant_a_aligned + mant_b_aligned;

    // 4. Normalization
    reg [7:0]  exp_res;
    reg [22:0] frac_res;

    always @(*) begin
        if (mant_sum[24]) begin
            // Carry occurred: shift right and increment exponent
            frac_res = mant_sum[23:1];
            exp_res  = target_exp + 1;
        end else begin
            // No carry: use bits 22 down to 0
            frac_res = mant_sum[22:0];
            exp_res  = target_exp;
        end
    end

    // 5. Final Result Assembly
    // Note: This design handles positive additions. 
    // Special check: If an input is 0, the result should be the other input.
    assign result = (a == 32'd0) ? b : 
                    (b == 32'd0) ? a : 
                    {1'b0, exp_res, frac_res};

endmodule