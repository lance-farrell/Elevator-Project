module FSM_TOP(
    input wire clk,
    input wire reset,
    input wire g_f, f_f, s_f, emerg_in,
    output wire [7:0] an,
    output wire [7:0] sseg,
    output wire emerg_out
);

    // Signal Declaration
    wire [3:0] disp_1, disp_2, disp_3, disp_4;
    wire new_clk;

    // Instantiate 7-segment LED Display module
        disp_hex_mux disp_unit (
            .clk(clk),            
            .reset(reset),
            
            // --- LEFT SIDE (Logic for "PLS ") ---
            // If emerg_out is 1, show the letter. If 0, show F (Blank).
            // hex7 (Far Left) -> P (Code C)
            .hex7(emerg_out ? 4'hC : 4'hF),
            // hex6 -> L (Code B)
            .hex6(emerg_out ? 4'hB : 4'hF), 
            // hex5 -> S (Use number 5, it looks like S)
            .hex5(emerg_out ? 4'h5 : 4'hF),
            // hex4 -> Blank
            .hex4(4'hF),
    
            // --- RIGHT SIDE (Controlled by FSM) ---
            .hex3(disp_4), // H
            .hex2(disp_3), // E
            .hex1(disp_2), // L
            .hex0(disp_1), // P
            
            .dp_in(4'b1111),      
            .an(an),              // Make sure to update 'output wire [7:0] an' at the top of this file!
            .sseg(sseg)
        );

    // Instantiate the control counter to lower 100MHz to ~1Hz
    cntr_cntr_unit cntr_unit (
        .clk(clk),
        .out(new_clk)
    );

    // Instantiate the FSM
    FSM fsm_call (
        .clk(new_clk),
        .clk_fast(clk),        // Uses SLOW ~1Hz clock for logic
        .reset(reset),
        .g_f(g_f),
        .f_f(f_f),
        .s_f(s_f),
        .emerg_in(emerg_in),
        .emerg_out(emerg_out),
        .disp_1(disp_1),
        .disp_2(disp_2),
        .disp_3(disp_3),
        .disp_4(disp_4)
    );

endmodule
