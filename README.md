# Background information
This project includes a SystemVerilogHDL implementation of an 8-bit CPU in Intel Quartus Prime. The CPU includes an arithmetic logic unit (ALU), control unit (CU), and three registers with a simple instruction set.

Additionally, an opcode decoder module was attempted, but wasn't completed due to me not being fully cognizant of what's synthesizable and what is not in SystemVerilog. The main challenge here is that string type variables aren't synthesizable (even if they are, they probably will too be inefficient to be practical). 


