`timescale 1ns/1ps

module tb;

// Input signals
reg [3:0] a, b;
reg [2:0] alu_op;

// Actual ALU outputs
wire [3:0] alu_out;
wire zero, carry, overflow;

// Reference model outputs
reg [3:0] expected_out;
reg expected_zero;
reg expected_carry;
reg expected_overflow;
reg [4:0] expected_temp;

// Counters
integer error_count;
integer test_count;
integer i, j, k;

// Instantiate ALU
alu uut (
    .a(a),
    .b(b),
    .alu_op(alu_op),
    .alu_out(alu_out),
    .zero(zero),
    .carry(carry),
    .overflow(overflow)
);

// Self-checking testbench
initial begin

    error_count = 0;
    test_count = 0;

    $display("==================================");
    $display("Starting ALU Exhaustive Verification");
    $display("==================================");

    // Test all 4096 combinations
    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 8; k = k + 1) begin

                // Apply inputs
                a = i;
                b = j;
                alu_op = k;

                // Calculate expected results
                expected_out = 4'b0000;
                expected_carry = 1'b0;
                expected_overflow = 1'b0;
                expected_temp = 5'b00000;

                case (alu_op)

                    // Addition
                    3'b000: begin
                        expected_temp =
                            {1'b0, a} + {1'b0, b};

                        expected_out = expected_temp[3:0];
                        expected_carry = expected_temp[4];

                        expected_overflow =
                            (~(a[3] ^ b[3])) &
                            (expected_out[3] ^ a[3]);
                    end

                    // Subtraction
                    3'b001: begin
                        expected_temp =
                            {1'b0, a} +
                            {1'b0, ~b} + 5'b00001;

                        expected_out = expected_temp[3:0];
                        expected_carry = expected_temp[4];

                        expected_overflow =
                            (a[3] ^ b[3]) &
                            (expected_out[3] ^ a[3]);
                    end

                    // AND
                    3'b010: begin
                        expected_out = a & b;
                    end

                    // OR
                    3'b011: begin
                        expected_out = a | b;
                    end

                    // XOR
                    3'b100: begin
                        expected_out = a ^ b;
                    end

                    // Left shift
                    3'b101: begin
                        expected_out = a << 1;
                    end

                    // Right shift
                    3'b110: begin
                        expected_out = a >> 1;
                    end

                    // Default
                    3'b111: begin
                        expected_out = 4'b0000;
                    end

                    default: begin
                        expected_out = 4'b0000;
                    end

                endcase

                // Calculate expected zero flag
                expected_zero = (expected_out == 4'b0000);

                // Wait for ALU output
                #10;

                test_count = test_count + 1;

                // Compare all four outputs
                if ((alu_out !== expected_out) ||
                    (zero !== expected_zero) ||
                    (carry !== expected_carry) ||
                    (overflow !== expected_overflow)) begin

                    error_count = error_count + 1;

                    $display(
                        "ERROR: A=%b B=%b OP=%b | OUT=%b EXP=%b | ZERO=%b EXP=%b | CARRY=%b EXP=%b | OVERFLOW=%b EXP=%b",
                        a, b, alu_op,
                        alu_out, expected_out,
                        zero, expected_zero,
                        carry, expected_carry,
                        overflow, expected_overflow
                    );

                end

            end
        end
    end

    // Final verification report
    $display("");
    $display("==================================");
    $display("ALU VERIFICATION REPORT");
    $display("==================================");

    $display("Total test cases : %0d", test_count);
    $display("Total mismatches : %0d", error_count);

    if (error_count == 0) begin
        $display("RESULT: PASS");
    end
    else begin
        $display("RESULT: FAIL");
    end

    $display("==================================");

    $finish;

end

endmodule
