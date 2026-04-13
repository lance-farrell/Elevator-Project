module FSM(
    input clk,          // Slow 1Hz clock
    input clk_fast,     // Fast 100MHz clock
    input reset,
    input g_f, f_f, s_f,
    input emerg_in,
    output reg [3:0] disp_1, disp_2, disp_3, disp_4,
    output reg emerg_out
);

    // EXPANDED State Encoding (3 Bits now!)
    // 0-2 are Floors, 3 is Emerg, 4 is Closing, 5 is Opening
    parameter [2:0] GROUND = 3'd0, FIRST = 3'd1, SECOND = 3'd2;
    parameter [2:0] EMERGENCY = 3'd3, CLOSING = 3'd4, OPENING = 3'd5;

    reg [2:0] state;
    reg [2:0] next_state;
    reg [2:0] req_floor; 

    // 1. FAST INPUT MEMORY (Same as before)
    always @(posedge clk_fast or posedge reset) begin
        if (reset) begin
            req_floor <= GROUND; 
        end else begin
            if (s_f)      req_floor <= SECOND;
            else if (f_f) req_floor <= FIRST;
            else if (g_f) req_floor <= GROUND;
        end
    end

    // 2. SLOW STATE MOVEMENT (Same as before)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= GROUND;
        end else begin
            state <= next_state;
        end
    end

    // 3. NEW NEXT STATE LOGIC
    always @(*) begin
        next_state = state; 
        emerg_out = 0;      

        case (state)
            // --- IDLE STATES (Floors) ---
            // If we need to move, go to CLOSING first!
            GROUND: begin
                if (emerg_in) next_state = EMERGENCY;
                else if (req_floor != GROUND) next_state = CLOSING; 
            end
            FIRST: begin
                if (emerg_in) next_state = EMERGENCY;
                else if (req_floor != FIRST) next_state = CLOSING;
            end
            SECOND: begin
                if (emerg_in) next_state = EMERGENCY;
                else if (req_floor != SECOND) next_state = CLOSING;
            end

            // --- ANIMATION STATES ---
            CLOSING: begin
                if (emerg_in) next_state = EMERGENCY;
                else next_state = OPENING; // Wait 1 sec, then Open
            end

            OPENING: begin
                if (emerg_in) next_state = EMERGENCY;
                else begin
                    // Done opening, now arrive at the requested floor
                    if (req_floor == 2'd0) next_state = GROUND;
                    else if (req_floor == 2'd1) next_state = FIRST;
                    else if (req_floor == 2'd2) next_state = SECOND;
                end
            end

            // --- EMERGENCY ---
            EMERGENCY: begin
                emerg_out = 1; 
                if (!emerg_in) next_state = GROUND; 
            end
        endcase
    end

 
    
    // 4. DISPLAY LOGIC (With Animation Text) EXTRA CREDIT
    always @(*) begin
        // Default Blank
        disp_4 = 4'hF; disp_3 = 4'hF; disp_2 = 4'hF; disp_1 = 4'hF;
        
        if (state == EMERGENCY) begin
            // H E L P
            disp_4 = 4'hA; disp_3 = 4'hE; disp_2 = 4'hB; disp_1 = 4'hC;
        end 
        else if (state == CLOSING) begin
            // C L O S (Using our new 'D' for C, and '5' for S)
            disp_4 = 4'h8; // C
            disp_3 = 4'hB; // L
            disp_2 = 4'h0; // O
            disp_1 = 4'h5; // S
        end
        else if (state == OPENING) begin
            // O P E n (Using our new 'F' for n)
            disp_4 = 4'h0; // O
            disp_3 = 4'hC; // P
            disp_2 = 4'hE; // E
            disp_1 = 4'h9; // n
        end
        else begin
            // NORMAL FLOOR DISPLAY
            // Display 1: Current Floor
            if (state == GROUND) disp_1 = 4'h0;
            else if (state == FIRST)  disp_1 = 4'h1;
            else if (state == SECOND) disp_1 = 4'h2;
            else disp_1 = 4'h0;

            // Display 2: Requested Floor
            if (req_floor == 2'd0) disp_2 = 4'h0;
            else if (req_floor == 2'd1) disp_2 = 4'h1;
            else if (req_floor == 2'd2) disp_2 = 4'h2;
            else disp_2 = 4'h0;
        end
    end
endmodule