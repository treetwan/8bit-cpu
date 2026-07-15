`timescale 1ns/1ps //time unit and precision

module cpu_controlunit_TB();

parameter CLK_HALF_PERIOD = 5;

    logic rstn, clk;
    logic ex_btn;
    logic [3:0] opcode;
    logic [3:0] F;
    logic [1:0] B_sel;
    logic write_a, write_b, write_o;

    // Instantiate the cpu_controlunit
    cpu_controlunit control_unit_inst (
        .clk(clk), 
        .rstn(rstn), 
        .ex_btn(ex_btn), 
        .op_code(opcode), 
        .F(F), 
        .B_sel(B_sel), 
        .write_a(write_a), 
        .write_b(write_b), 
        .write_o(write_o)
    );

    // Clock generation 
    initial begin
        clk = 1'b0;
        forever #CLK_HALF_PERIOD clk = ~clk; // Toggle clock every CLK_HALF_PERIOD ns
    end

    // Reset generation
    initial begin
        rstn = 1'b0; // Deassert reset to start the CPU
        #10 rstn = 1'b1; // Reassert reset after some time to initialize the CPU
    end

    initial begin
        // Test case: Provide an opcode and check control signals
        ex_btn = 1'b1; // normal high
        F       <= 4'b0000;         // default: do nothing
        B_sel   <= 2'b00;
        write_a <= 1'b0;
        write_b <= 1'b0;
        write_o <= 1'b0;

        opcode = 4'b0000; // NOP
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0000, B_sel: 00, write_a: 0, write_b: 0, write_o: 0");

        opcode = 4'b0001; // INPUT
        #15; // Wait for control unit to process
        
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0001, B_sel: 11, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b0010; // OUTPUT
        #15; // Wait for control unit to process
        
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0000, B_sel: 00, write_a: 0, write_b: 0, write_o: 1");
        
        opcode = 4'b0011; // MOV B,A
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0000, B_sel: 00, write_a: 0, write_b: 1, write_o: 0");

        opcode = 4'b0100; // SHL    
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 1001, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b0101; // SHR
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 1000, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b0110; // AND
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0010, B_sel: 00, write_a: 0, write_b: 0, write_o: 0");

        opcode = 4'b0111; // OR
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0011, B_sel: 00, write_a: 0, write_b: 0, write_o: 0");

        opcode = 4'b1000; // INC A
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0100, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b0111; // INC B
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0011, B_sel: 00, write_a: 0, write_b: 1, write_o: 0");

        opcode = 4'b1000; // ADD A,B
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0100, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b1001; // SUB A,B
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0101, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");  

        opcode = 4'b1010; // AND A,B
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0110, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");

        opcode = 4'b1011; // OR A,B
        #15; // Wait for control unit to process
        // Check results
        $display("Test Case - Opcode: %b", opcode);
        $display("Control Signals - F: %b, B_sel: %b, write_a: %b, write_b: %b, write_o: %b", F, B_sel, write_a, write_b, write_o);
        $display("Expected - F: 0111, B_sel: 00, write_a: 1, write_b: 0, write_o: 0");
      
        $stop; // End of simulation    
    end
endmodule