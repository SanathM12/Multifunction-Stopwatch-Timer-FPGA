module stopwatch( 
    input clk,             // System clock (e.g., 100 MHz)
    input reset,  
    input slow_clk,        // Slow clock for updating the stopwatch value (e.g., 10 Hz)
    input startstop,
    output reg [3:0] an,   // Anodes for the 7-segment displays
    output reg [6:0] sseg  // Segments for the 7-segment display
    );

    reg [15:0] seconds;  // 16-bit counter to store seconds value
    // Display multiplexing logic: Cycle through displays at system clock rate
    reg [1:0] display_index;  // 2-bit counter to cycle through the 4 displays (00 to 11)
    reg running;  // To track if the stopwatch is running or paused
    reg prev_startstop;  // To remember the previous state of the startstop signal
    
    // Extract individual digits for 4-digit display
    wire [3:0] thousands = seconds / 1000;  // Thousands digit
    wire [3:0] hundreds = (seconds % 1000) / 100;  // Hundreds digit
    wire [3:0] tens = (seconds % 100) / 10;  // Tens digit
    wire [3:0] ones = seconds % 10;  // Ones digit

    // 7-segment encoded values for each digit
    wire [6:0] seg_thousands, seg_hundreds, seg_tens, seg_ones;
    
    wire slow_clk_new;
    
    
    
    clk_div_other c2(
        .clk(clk),
        .reset(reset),
        .clk_out(slow_clk_new)
    );

    // Hex to 7-segment decoders for each digit
    hexto7segment decoder_thousands(.x(thousands), .r(seg_thousands));
    hexto7segment decoder_hundreds(.x(hundreds), .r(seg_hundreds));
    hexto7segment decoder_tens(.x(tens), .r(seg_tens));
    hexto7segment decoder_ones(.x(ones), .r(seg_ones));

  
  // Detect rising edge of startstop
    always @(posedge clk or posedge reset) begin
        if (thousands == 4'b1001 && hundreds == 4'b1001 && tens == 4'b1001 && ones == 4'b1001) begin
            running <= 0;
        end
        if (reset) begin
            prev_startstop <= 0;
            running <= 1;  // Initially, the stopwatch is running
        end else begin
            if (startstop && !prev_startstop) begin  // Rising edge detected
                running <= !running;  // Toggle the running state
            end
            prev_startstop <= startstop;  // Store the current startstop value for next cycle
        end
    end
  
    // CHANGING DIPSLAY INDEX TO GO ACROSS 4 DISPLAYS
    always @(posedge slow_clk_new or posedge reset) begin
        if (reset) begin
            display_index <= 2'b00;  // Start with the first display (ones) active
        end else begin
            if (display_index == 2'b11)
                display_index = 2'b00;
            else
                display_index <= display_index + 1;  // Cycle through the displays (00 -> 01 -> 10 -> 11)
        end
    end

    // Update which display is active based on the display_index
    always @(*) begin
        case (display_index)
            2'b00: begin
                an = 4'b1110;  // Activate the first display (ones)
                sseg = seg_ones;  // Show ones digit
            end
            2'b01: begin
                an = 4'b1101;  // Activate the second display (tens)
                sseg = seg_tens;  // Show tens digit
            end
            2'b10: begin
                an = 4'b1011;  // Activate the third display (hundreds)
                sseg = seg_hundreds;  // Show hundreds digit
            end
            2'b11: begin
                an = 4'b0111;  // Activate the fourth display (thousands)
                sseg = seg_thousands;  // Show thousands digit
            end
            default: begin
                an = 4'b1110;  // Default to the first display (ones)
                sseg = seg_ones;  // Default to ones digit
            end
        endcase
    end

    // Increment the stopwatch seconds on the slow clock
    always @(posedge slow_clk or posedge reset) begin
        if (reset)
            seconds <= 16'b0;  // Reset the stopwatch
        else if (running)
            seconds <= seconds + 1;  // Increment the seconds counter
    end

endmodule
