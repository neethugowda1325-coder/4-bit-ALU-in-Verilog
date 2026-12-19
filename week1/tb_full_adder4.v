module tb_ripple_adder4;

    reg [3:0] A, B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    reg [4:0] expected;

    integer i, j, k;
    integer errors;

    ripple_adder4 uut(
        A, B, Cin, Sum, Cout
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_ripple_adder4);

        errors = 0;

        for(i = 0; i < 16; i = i + 1) begin
            for(j = 0; j < 16; j = j + 1) begin
                for(k = 0; k < 2; k = k + 1) begin

                    A = i;
                    B = j;
                    Cin = k;

                    expected = i + j + k;

                    #10;

                    if ({Cout, Sum} !== expected) begin
                        $display("FAIL: A=%d B=%d Cin=%d",
                                  A, B, Cin);
                        errors = errors + 1;
                    end
                end
            end
        end

        if(errors == 0)
            $display("PASS: All 512 test cases passed!");
        else
            $display("FAIL: %d errors found", errors);

        $finish;
    end

endmodule
