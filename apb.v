module apb3 (
    input  wire         PCLK,         // Clock signal
    input  wire         PRESETn,      // Active-Low Reset
    input  wire         PSEL,         // Peripheral Select
    input  wire         PENABLE,      // Enable signal
    input  wire [31:0]  PADDR,        // Address bus
    input  wire         PWRITE,       // Write direction signal
    input  wire [31:0]  PWDATA,       // Write data bus
    output reg  [31:0]  PRDATA,       // Read data bus
    output reg          PREADY,       // Ready signal
    output reg          PSLVERR       // Error signal
);

    // Memory with 32-bit address space
    reg [31:0] memory [0:(1 << 32)-1]; // Memory with 32-bit addressing

    // State Machine: Operational States
    localparam IDLE   = 2'b00;
    localparam SETUP  = 2'b01;
    localparam ACCESS = 2'b10;

    reg [1:0] current_state, next_state; // State variables
    reg       error_flag;                // Error flag for invalid addresses

    // State transition logic
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (PSEL && !PENABLE)
                    next_state = SETUP; // Move to SETUP phase
                else
                    next_state = IDLE;
            end

            SETUP: begin
                if (PSEL && PENABLE)
                    next_state = ACCESS; // Move to ACCESS phase
                else
                    next_state = SETUP;
            end

            ACCESS: begin
                if (PREADY)
                    next_state = IDLE; // Return to IDLE after transfer
                else
                    next_state = ACCESS;
            end

            default: next_state = IDLE;
        endcase
    end

    // Output logic
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            PREADY   <= 1'b0;
            PSLVERR  <= 1'b0;
            PRDATA   <= 32'b0;
            error_flag <= 1'b0;
        end else begin
            case (current_state)
                IDLE: begin
                    PREADY   <= 1'b0;
                    PSLVERR  <= 1'b0;
                    error_flag <= 1'b0;
                end

                SETUP: begin
                    // Check if address is valid
                    error_flag <= (PADDR >= (1 << 32)); // Address validity (full 32-bit range)
                end

                ACCESS: begin
                    if (error_flag) begin
                        PREADY   <= 1'b1;
                        PSLVERR  <= 1'b1;
                        PRDATA   <= 32'b0; // No data on error
                    end else begin
                        PREADY   <= 1'b1;
                        PSLVERR  <= 1'b0;

                        if (PWRITE) begin
                            // Write operation
                            memory[PADDR] <= PWDATA; // Use full 32-bit address
                        end else begin
                            // Read operation
                            PRDATA <= memory[PADDR];
                        end
                    end
                end

                default: begin
                    PREADY  <= 1'b0;
                    PSLVERR <= 1'b0;
                end
            endcase
        end
    end

endmodule



/*module apb4 (
    input  wire         PCLK,         // Clock signal
    input  wire         PRESETn,      // Active-Low Reset
    input  wire         PSEL,         // Peripheral Select
    input  wire         PENABLE,      // Enable signal
    input  wire [31:0]  PADDR,        // Address bus
    input  wire         PWRITE,       // Write direction signal
    input  wire [31:0]  PWDATA,       // Write data bus
    input  wire [2:0]   PPROT,        // Protection type
    input  wire [3:0]   PSTRB,        // Write strobes for byte enable
    output reg  [31:0]  PRDATA,       // Read data bus
    output reg          PREADY,       // Ready signal
    output reg          PSLVERR       // Error signal
);

    // Internal registers to simulate peripheral memory
    reg [31:0] memory [0:15]; // Memory with 16 locations (addresses 0x0 to 0xF)
    reg        error_flag;    // Temporary register for error handling

    // State Machine: Operational States
    localparam IDLE   = 2'b00;
    localparam SETUP  = 2'b01;
    localparam ACCESS = 2'b10;

    reg [1:0] current_state, next_state; // State variables

    // Initialize signals
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            PRDATA   <= 32'b0;
            PREADY   <= 1'b0;
            PSLVERR  <= 1'b0;
            current_state <= IDLE;
            error_flag <= 1'b0;
        end else begin
            current_state <= next_state;
        end
    end

    // State Transition Logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (PSEL && !PENABLE) // Transition to SETUP on PSEL assertion
                    next_state = SETUP;
                else
                    next_state = IDLE;
            end

            SETUP: begin
                if (PSEL && PENABLE) // Transition to ACCESS on PENABLE assertion
                    next_state = ACCESS;
                else
                    next_state = SETUP;
            end

            ACCESS: begin
                if (PREADY) // Return to IDLE after transfer completion
                    next_state = IDLE;
                else
                    next_state = ACCESS; // Remain in ACCESS for wait states
            end

            default: next_state = IDLE; // Default state
        endcase
    end

    // Output Logic
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            PREADY  <= 1'b0;
            PSLVERR <= 1'b0;
            PRDATA  <= 32'b0;
            error_flag <= 1'b0;
        end else begin
            case (current_state)
                IDLE: begin
                    PREADY  <= 1'b0;
                    PSLVERR <= 1'b0;
                    error_flag <= 1'b0;
                end

                SETUP: begin
                    // Check address validity and prepare for read/write
                    error_flag <= (PADDR[31:4] != 0); // Example: valid address range is 0x0 to 0xF
                end

                ACCESS: begin
                    if (error_flag) begin
                        PREADY  <= 1'b1; // Indicate completion with error
                        PSLVERR <= 1'b1;
                        PRDATA  <= 32'b0; // No data on error
                    end else begin
                        PREADY  <= 1'b1; // Indicate transfer completion
                        PSLVERR <= 1'b0;

                        if (PWRITE) begin
                            // Write operation with byte enable
                            if (PSTRB[0]) memory[PADDR[3:0]][7:0]   <= PWDATA[7:0];
                            if (PSTRB[1]) memory[PADDR[3:0]][15:8]  <= PWDATA[15:8];
                            if (PSTRB[2]) memory[PADDR[3:0]][23:16] <= PWDATA[23:16];
                            if (PSTRB[3]) memory[PADDR[3:0]][31:24] <= PWDATA[31:24];
                        end else begin
                            // Read operation
                            PRDATA <= memory[PADDR[3:0]];
                        end
                    end
                end

                default: begin
                    PREADY  <= 1'b0;
                    PSLVERR <= 1'b0;
                end
            endcase
        end
    end

endmodule
*/