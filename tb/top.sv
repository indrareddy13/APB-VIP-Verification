module top;

    import uvm_pkg::*;           // Import UVM Package
    import apb_pkg::*;           // Import APB Package

    bit clk;                     // Clock signal

    // Clock Generation
    always #5 clk = ~clk;

    // Instantiate the APB Interface
    apb_if vif(clk);

    // Instantiate DUT
    /*apb3 dut (
        .PCLK(vif.clk),          // Clock
        .PRESETn(vif.presetn),   // Reset
        .PSEL(vif.psel),         // Peripheral Select
        .PENABLE(vif.penable),   // Enable
        .PADDR(vif.paddr),       // Address
        .PWRITE(vif.pwrite),     // Write
        .PWDATA(vif.pwdata),     // Write Data
        .PRDATA(vif.prdata),     // Read Data
        .PREADY(vif.pready),     // Ready
        .PSLVERR(vif.pslverr)    // Error
    );*/

    // Initial Block
    initial begin
        // Generate VCS Waveform Dump
        `ifdef VCS
            $fsdbDumpvars(0, top);
        `endif

        // Bind the Interface to UVM
        uvm_config_db#(virtual apb_if)::set(null, "*", "apb_if", vif);

        // Run UVM Test
        run_test("");
    end

endmodule

