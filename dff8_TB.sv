`timescale 1ns/1ps //time unit and precision

module dff8_TB();

parameter CLK_HALF_PERIOD = 5;

    logic clk, rstn, en;
    logic [7:0] D;
    logic [7:0] Q;

    // Instantiate the dff8
    dff8 dff8_inst (
        .clk(clk), 
        .rstn(rstn), 
        .en(en), 
        .D(D), 
        .Q(Q)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #CLK_HALF_PERIOD clk = ~clk; // Toggle clock every CLK_HALF_PERIOD ns
    end

    // Reset generation
    initial begin
        rstn = 1'b0; // Deassert reset to start the DFF
        #10 rstn = 1'b1; // Reassert reset after some time to initialize the DFF
    end

    initial begin
        // Test case: Write data to D and check Q
        en = 1'b1; // Enable writing
        D = 8'b10101010; // Example data input
        #5; 
        // Check results
        $display("Test Case - Write Enabled:");
        $display("D: %b, Q (Output): %b", D, Q);
        $display("Expected Q: %b", D);

        // Test case: Disable writing and change D, Q should not change
        en = 1'b0; // Disable writing
        D = 8'b01010101; // Change data input
        #10; 

        // Check results again to ensure Q does not change when en is low
        $display("Test Case - Write Disabled:");
        $display("D: %b, Q (Output): %b", D, Q);
        $display("Expected Q: %b", 8'b10101010); // Should remain unchanged from previous value

        // Test case: Assert reset and check Q is cleared
        rstn = 1'b0; // Assert reset
        #10; 
        // Check results
        $display("Test Case - Reset Asserted:");
        $display("D: %b, Q (Output): %b", D, Q);
        $display("Expected Q: %b", 8'b0); // Should be cleared to 0

    end
endmodule