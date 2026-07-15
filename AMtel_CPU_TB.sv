`timescale 1ns/1ps //time unit and precision

module AMtel_CPU_TB();

parameter CLK_HALF_PERIOD = 5;

    logic rstn, clk;
    logic ex_btn;
    logic [3:0] opcode;
    logic [7:0] ext_data;
    logic [7:0] OUT_reg;

    // for debugging
    logic [7:0] A_reg; 
    logic [7:0] B_reg;
    logic [7:0] C_bus;    

    logic CF, ZF;

    logic [3:0] data_opcode[0:255]; // Array to hold opcode test vectors
    logic [7:0] data_ext_data[0:255]; // Array to hold ext_data test vectors
    
    logic [7:0] data_OUT_reg[0:255]; // Array to hold expected OUT_reg values

    // Instantiate the AMtel_CPU
    AMtel_CPU amtel_cpu_inst (

        //debugging
        .A(A_reg),
        .B(B_reg),
        .C(C_bus),

        .rstn(rstn), 
        .clk(clk), 
        .ex_btn(ex_btn), 
        .opcode(opcode), 
        .ext_data(ext_data), 
        .OUT_reg(OUT_reg), 
        .CF(CF), 
        .ZF(ZF)
    );

    // Clock generation 
    initial begin
        clk = 1'b0;
        forever #CLK_HALF_PERIOD clk = ~clk;
    end

    // Reset generation 
    initial begin
        rstn = 1'b0; // Deassert reset to start the CPU
        #10 rstn = 1'b1; // Reassert reset after some time to initialize the CPU
    end    

    initial
    begin
        $readmemb("opcode.txt", data_opcode);
        $readmemb("ext_data.txt", data_ext_data);
        $readmemb("OUT_reg_expected.txt", data_OUT_reg);
        #15;

        $monitor("time: %0t ns, opcode = %b, ext_data = %b, OUT_reg = %b, A = %b, B = %b, C = %b, CF = %b, ZF = %b, data = %b", $time, opcode, ext_data, OUT_reg, A_reg, B_reg, C_bus, CF, ZF, data_OUT_reg[0]);
        for (int i=0; i<256; i++)
        begin
            opcode = data_opcode[i];
            ext_data = data_ext_data[i];
            #4; // Wait for the CPU to process the inputs
            assert (OUT_reg == data_OUT_reg[i]) 
                else
                begin
                    $display ("Test failed at index %0d, time: %0t ns: Expected OUT_reg = %b, Got OUT_reg = %b", i, $time, data_OUT_reg[i], OUT_reg);
                end
            #6; // Wait before the next test case
        end
        $stop; // End the simulation after all tests are done
    end
endmodule