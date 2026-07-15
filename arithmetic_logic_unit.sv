module arithmetic_logic_unit(A_bus, B_bus, F, C, CF, ZF);

    input  logic [7:0] A_bus;
    input  logic [7:0] B_bus;
    input  logic [3:0] F;
    output logic [7:0] C;
    output logic CF; // carry flag
    output logic ZF; // zero flag

    always_comb begin
        // Defaults
        CF = 1'b0;
        ZF = 1'b0;
        C = 8'h00;

        case (F)
            4'b0000: C = A_bus;                                        // C = A 
            4'b0001: C = B_bus;                                        // C = B
            4'b0010: C = A_bus + 8'd1;                                 // INC A
            4'b0011: C = B_bus + 8'd1;                                 // INC B
            4'b0100: {CF, C} = {1'b0, A_bus} + {1'b0, B_bus};          // ADD A,B
            4'b0101: {CF, C} = {1'b0, A_bus} - {1'b0, B_bus};          // SUB A,B
            4'b0110: C = A_bus & B_bus;                                // AND A,B
            4'b0111: C = A_bus | B_bus;                                // OR  A,B
            4'b1000: C = A_bus >> 1;                                   // SHR 
            4'b1001: C = A_bus << 1;                                   // SHL 
            default: C = 8'h00;
        endcase

        ZF = (C == 8'h00);
    end

endmodule