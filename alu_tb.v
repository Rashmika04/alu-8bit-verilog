`timescale 1ns/1ps

module alu_tb;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] result;
    wire       zero, carry;

    // Instantiate the ALU
    alu dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero),
        .carry(carry)
    );

    initial begin
        $dumpfile("alu.vcd");     // waveform file
        $dumpvars(0, alu_tb);     // dump all signals

        $display("Starting ALU Testbench...");
        $display("Time\t a\t b\t op\t result\t zero\t carry");

        // Test ADD
        a = 8'd10; b = 8'd25; op = 3'b000; #10;
        $display("%0t\t %d\t %d\t %b\t %d\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test SUB
        a = 8'd50; b = 8'd20; op = 3'b001; #10;
        $display("%0t\t %d\t %d\t %b\t %d\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test AND
        a = 8'hF0; b = 8'h0F; op = 3'b010; #10;
        $display("%0t\t %h\t %h\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test OR
        a = 8'hF0; b = 8'h0F; op = 3'b011; #10;
        $display("%0t\t %h\t %h\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test XOR
        a = 8'hAA; b = 8'h55; op = 3'b100; #10;
        $display("%0t\t %h\t %h\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test NOT
        a = 8'h0F; b = 8'h00; op = 3'b101; #10;
        $display("%0t\t %h\t %h\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test SLL
        a = 8'h01; b = 8'd3;  op = 3'b110; #10;
        $display("%0t\t %h\t %d\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        // Test SRL
        a = 8'h80; b = 8'd2;  op = 3'b111; #10;
        $display("%0t\t %h\t %d\t %b\t %h\t %b\t %b", $time, a, b, op, result, zero, carry);

        $display("Simulation finished successfully!");
        $finish;
    end
endmodule