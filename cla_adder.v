// =====================================================================
// 4-Bit Carry Lookahead Adder (CLA)
// Fully unrolled carry logic for high-speed combinational execution
// =====================================================================

module cla_adder (
    input  wire [3:0] A,      // 4-bit input A
    input  wire [3:0] B,      // 4-bit input B
    input  wire       Cin,    // Initial Carry-In
    output wire [3:0] Sum,    // 4-bit Sum
    output wire       Cout    // Final Carry-Out
);

    wire [3:0] P; // Propagate 
    wire [3:0] G; // Generate
    wire [4:0] C; // Internal Carry vector (C[0] to C[4])

    // -------------------------------------------------------------------------
    // 1. Generate (G) and Propagate (P) Signals
    // -------------------------------------------------------------------------
    assign P = A ^ B;  
    assign G = A & B;  

    // -------------------------------------------------------------------------
    // 2. Fully Unrolled Carry Lookahead Logic (O(1) Delay)
    // -------------------------------------------------------------------------
    assign C[0] = Cin;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0]);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C[0]);
    
    assign C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & C[0]);

    // -------------------------------------------------------------------------
    // 3. Final Sum and Carry-Out Routing
    // -------------------------------------------------------------------------
    assign Sum  = P ^ C[3:0];
    assign Cout = C[4];

endmodule