module cpu_controlunit(clk, rstn, ex_btn, op_code, F, B_sel, write_a, write_b, write_o);

// Input output declaration
	input logic clk, rstn, ex_btn;
	input logic [3:0] op_code;
	
	output logic write_a, write_b, write_o;
	output logic [1:0] B_sel;
	output logic [3:0] F;
	
// Opcode decoder
always_ff @(posedge clk) begin

	if (rstn) begin
			F       <= 4'b0000;         // default: NOP, no writes
			B_sel   <= 2'b00;
			write_a <= 1'b0;
			write_b <= 1'b0;
			write_o <= 1'b0;

			case(op_code)
				4'b0000: begin // NOP - do nothing
				end
				
				4'b0001: begin // INPUT: Load input into register A
					B_sel <= 2'b11;
					F <= 4'b0001; // ALU: C <= B
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				4'b0010: begin // OUTPUT: Move A to Output register
					F <= 4'b0000; // ALU: C <= A
					
					write_a <= 1'b0;
					write_b <= 1'b0;
					write_o <= 1'b1;
				end
				
				4'b0011: begin // MOV B,A: Load reg A into reg B
					F <= 4'b0000; // ALU: C <= A
					
					write_a <= 1'b0;
					write_b <= 1'b1;
					write_o <= 1'b0;
				end
				
				4'b0100: begin // SHL: Left shift A
					F <= 4'b1001; // ALU: C <= A << 1;
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				4'b0101: begin // SHR: Right shift A
					F <= 4'b1000; // ALU: C <= A >> 1;
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				4'b0110: begin // INC A: Increment A by 1
					F <= 4'b0010; // ALU: C <= A + 1;
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				4'b0111: begin // INC B: Increment B by 1
					F <= 4'b0011; // ALU: C <= B + 1;
					
					write_a <= 1'b0;
					write_b <= 1'b1;
					write_o <= 1'b0;
				end
					
				4'b1000: begin // ADD A,B: A + B, store in A
					B_sel <= 2'b00;
					F <= 4'b0100; // ALU: C <= A + B;
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end	
				
				4'b1001: begin // SUB A,B: A - B, store in A
					B_sel <= 2'b00;
					F <= 4'b0101; // ALU: C <= A - B;
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				4'b1010: begin // AND A,B: AND A with B, store in A
					B_sel <= 2'b00;
					F <= 4'b0110; // ALU: C <= A AND B
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
					
				4'b1011: begin // OR A,B: OR A with B, store in A
					B_sel <= 2'b00;
					F <= 4'b0111; // ALU: C <= A OR B
					
					write_a <= 1'b1;
					write_b <= 1'b0;
					write_o <= 1'b0;
				end
				
				default: begin
				
				end
				
			endcase
		end
	end

endmodule
