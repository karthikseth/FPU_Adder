`timescale 1ns / 1ps

module fpu_tb;
    reg [31:0] a, b;
    wire [31:0] result;

    // Instantiate Unit Under Test (UUT)
    fpu_add uut (
        .a(a),
        .b(b),
        .result(result)
    );

    initial begin
        $display("------------------------------------------------------------");
        $display("Time\t\tA\t\tB\t\tResult\t\tExpected");
        $display("------------------------------------------------------------");

        // Test 1: 1.0 + 2.0 = 3.0
        a = 32'h3F800000; b = 32'h40000000; #10;
        $display("%0t\t%h\t%h\t%h\t40400000", $time, a, b, result);

        // Test 2: 3.0 + 1.0 = 4.0
        a = 32'h40400000; b = 32'h3F800000; #10;
        $display("%0t\t%h\t%h\t%h\t40800000", $time, a, b, result);

        // Test 3: 0.5 + 0.5 = 1.0
        // 0.5 is 3F000000
        a = 32'h3F000000; b = 32'h3F000000; #10;
        $display("%0t\t%h\t%h\t%h\t3F800000", $time, a, b, result);

        // Test 4: Addition with Zero (a + 0)
        a = 32'h40A00000; b = 32'h00000000; #10;
        $display("%0t\t%h\t%h\t%h\t%h (Zero Case)", $time, a, b, result, a);

        $display("------------------------------------------------------------");
        $finish;
    end
endmodule