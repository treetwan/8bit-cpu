module AMtel_CPU(
	input logic rstn, clk,
	input logic ex_btn,
	input logic [3:0] opcode,
	input logic [7:0] ext_data,
	output logic [7:0] OUT_reg,
	output logic CF, ZF,

	// for debugging
	output logic [7:0] A, B, C
);

	logic write_a, write_b, write_o;
	logic [1:0] B_sel;
	logic [3:0] F;
	logic [7:0] A_bus, B_bus, C_bus;
	logic [7:0] B_reg; 


	//control_unit
	cpu_controlunit cpu_controlunit_inst(.clk(clk), .rstn(rstn), .ex_btn(ex_btn), .op_code(opcode), .F(F), 
													 .B_sel(B_sel), .write_a(write_a), .write_b(write_b), .write_o(write_o));					



	//arithmetic_logic_unit
	arithmetic_logic_unit arithmetic_logic_unit_inst(.A_bus(A_bus), .B_bus(B_bus), .F(F), .C(C_bus), .CF(CF), .ZF(ZF));

	

	//mux41 (
	mux41 mux41_inst(.B_reg(B_reg), .ext_data(ext_data), .B_sel(B_sel), .B_bus(B_bus));



	//dff8 (a, b, o)
	dff8 dff8_inst_a(.clk(clk), .rstn(rstn), .en(write_a), .D(C_bus), .Q(A_bus));
	assign A = A_bus; //for debugging
	dff8 dff8_inst_b(.clk(clk), .rstn(rstn), .en(write_b), .D(C_bus), .Q(B_reg));
	assign B = B_reg; //for debugging
	dff8 dff8_inst_o(.clk(clk), .rstn(rstn), .en(write_o), .D(C_bus), .Q(OUT_reg));
	assign C = C_bus; //for debugging
	
	//assign A = A_bus;
	//assign B = B_reg;
	//assign C = C_bus;	

endmodule	

					