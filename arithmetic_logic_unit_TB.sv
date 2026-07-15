`timescale 1ns/1ps //time unit and precision

module arithmetic_logic_unit_TB();

    logic [7:0] A_bus, B_bus, C_bus;
    logic [3:0] F;
    logic CF, ZF;

    // Instantiate the arithmetic_logic_unit
    arithmetic_logic_unit alu_inst (
        .A_bus(A_bus), 
        .B_bus(B_bus), 
        .F(F), 
        .C(C_bus), 
        .CF(CF), 
        .ZF(ZF)
    );

    initial begin
        A_bus = 8'b00000001; // Example input A
        B_bus = 8'b11111111; // Example input B
        
        // Test case 1: C = A   
        F = 4'b0000;       
        #10; 

        // Check results
        $display("Test Case 1 - C = A:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus);
        $display("Expected CF: 0, ZF: 0");

        // Test case 2:  C = B
        F = 4'b0001; 
        #10; 
        //Check results 
        $display("Test Case 2 - C = B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", B_bus);
        $display("Expected CF: 0, ZF: 0");

        // Test case 3: INC A
        F = 4'b0010;
        #10;
        // Check results
        $display("Test Case 3 - INC A:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus + 1);
        $display("Expected CF: 0, ZF: 0");

        // Test case 4: INC B
        F = 4'b0011;
        #10;
        // Check results
        $display("Test Case 4 - INC B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", B_bus + 1);
        $display("Expected CF: 1, ZF: 0");

        // Test case 5: ADD A,B
        F = 4'b0100;
        #10;
        // Check results
        $display("Test Case 5 - ADD A,B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus + B_bus);
        $display("Expected CF: 1, ZF: 0");

        // Test case 6: SUB A,B
        F = 4'b0101;
        #10;
        // Check results
        $display("Test Case 6 - SUB A,B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus - B_bus);
        $display("Expected CF: 1, ZF: 0");

        // Test case 7: AND A,B
        F = 4'b0110;
        #10;
        // Check results
        $display("Test Case 7 - AND A,B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus & B_bus);
        $display("Expected CF: 0, ZF: 0");

        // Test case 8: OR A,B
        F = 4'b0111;
        #10;
        // Check results
        $display("Test Case 8 - OR A,B:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus | B_bus);
        $display("Expected CF: 0, ZF: 0");

        // Test case 9: SHR A
        F = 4'b1000;
        #10;
        // Check results
        $display("Test Case 9 - SHR A:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus >> 1);
        $display("Expected CF: 0), ZF: 0");
        // Test case 10: SHL A
        F = 4'b1001;
        #10;
        // Check results
        $display("Test Case 10 - SHL A:");
        $display("A: %b, B: %b, C (Result): %b, CF: %b, ZF: %b", A_bus, B_bus, C_bus, CF, ZF);
        $display("Expected C: %b", A_bus << 1);
        $display("Expected CF: 0, ZF: 0");

        $stop; // End of simulation    
    end
endmodule
