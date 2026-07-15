module mux41 (
    input  logic [7:0] B_reg,     // B register output
    input  logic [7:0] ext_data,  // External 8-bit switch data
    input  logic [1:0] B_sel,     // Select lines
    output logic [7:0] B_bus      // Output to B bus (ALU input)
);

    always_comb begin
        case (B_sel)
            2'b00:   B_bus = B_reg;
            2'b01:   B_bus = 8'b0;
            2'b10:   B_bus = 8'b0;
            2'b11:   B_bus = ext_data;
            default: B_bus = 8'b0;
        endcase
    end

endmodule
