module cla_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    reg        Cin;
    
    wire [3:0] Sum;
    wire       Cout;
    
    integer p, f;

    // Instantiate DUT
    cla_adder dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // Verification Task
    task check_adder;
        input integer tc_num;
        input [3:0]   expected_sum;
        input         expected_cout;
        begin
            #1; // Wait for combinational logic propagation
            if (Sum === expected_sum && Cout === expected_cout) begin
                p = p + 1;
                $display("PASS: TC%0d | A=%b B=%b Cin=%b | Sum=%b Cout=%b", tc_num, A, B, Cin, Sum, Cout);
            end else begin
                f = f + 1;
                $display("FAIL: TC%0d | Expected: Sum=%b Cout=%b | Got: Sum=%b Cout=%b", tc_num, expected_sum, expected_cout, Sum, Cout);
            end
            #9;
        end
    endtask

    initial begin
        p = 0; f = 0;
        
        $display("\n--- Starting Carry Lookahead Adder Simulation ---");

        // TC1: Zero test
        A = 4'b0000; B = 4'b0000; Cin = 0; check_adder(1, 4'b0000, 0);

        // TC2: Simple addition without carry
        A = 4'b0001; B = 4'b0010; Cin = 0; check_adder(2, 4'b0011, 0);

        // TC3: Addition generating a carry-out
        A = 4'b1100; B = 4'b1010; Cin = 1; check_adder(3, 4'b0111, 1);

        // TC4: Maximum values saturation
        A = 4'b1111; B = 4'b1111; Cin = 0; check_adder(4, 4'b1110, 1);

        // TC5: Mixed bits with carry-in
        A = 4'b0101; B = 4'b0011; Cin = 1; check_adder(5, 4'b1001, 0);

        // TC6: Alternating bits
        A = 4'b1010; B = 4'b0101; Cin = 0; check_adder(6, 4'b1111, 0);

        // TC7: Full Carry Propagation Ripple Test (Checks if P network works)
        A = 4'b1111; B = 4'b0000; Cin = 1; check_adder(7, 4'b0000, 1);

        $display("\n=== %0d passed %0d failed ===", p, f);
        $finish;
    end

    // Waveforms
    initial begin
        $dumpfile("cla_waves.vcd");
        $dumpvars(0, cla_tb);
    end

endmodule