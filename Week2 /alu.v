module alu (
    input [3:0] a,
    input [3:0] b,
    input [2:0] alu_op,

    output reg [3:0] alu_out,
    output reg zero,
    output reg carry,
    output reg overflow
);

    reg [4:0] temp;

    always @(*) begin

        // Default values
        alu_out = 4'b0000;
        zero = 1'b0;
        carry = 1'b0;
        overflow = 1'b0;
        temp = 5'b00000;

        // Opcode-based operation selection
        case (alu_op)

            // 000 - Addition
            3'b000: begin
                temp = {1'b0, a} + {1'b0, b};
                alu_out = temp[3:0];
                carry = temp[4];
                overflow = (~(a[3] ^ b[3])) &
                           (alu_out[3] ^ a[3]);
            end

            // 001 - Subtraction using 2's complement
            3'b001: begin
                temp = {1'b0, a} +
                       {1'b0, ~b} + 5'b00001;
                alu_out = temp[3:0];
                carry = temp[4];
                overflow = (a[3] ^ b[3]) &
                           (alu_out[3] ^ a[3]);
            end

            // 010 - AND
            3'b010: begin
                alu_out = a & b;
            end

            // 011 - OR
            3'b011: begin
                alu_out = a | b;
            end

            // 100 - XOR
            3'b100: begin
                alu_out = a ^ b;
            end

            // 101 - Shift Left
            3'b101: begin
                alu_out = a << 1;
            end

            // 110 - Shift Right
            3'b110: begin
                alu_out = a >> 1;
            end

            // 111 - Default
            3'b111: begin
                alu_out = 4'b0000;
            end

            default: begin
                alu_out = 4'b0000;
            end

        endcase

        // Zero Flag
        zero = (alu_out == 4'b0000);

    end

endmodule
