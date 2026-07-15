# Background information
This project includes a SystemVerilogHDL implementation of an 8-bit CPU in Intel Quartus Prime. The CPU includes an arithmetic logic unit (ALU), control unit (CU), and three registers with a simple instruction set.

Additionally, an opcode decoder module was attempted, but wasn't completed due to me not being fully cognizant of what's synthesizable and what is not in SystemVerilog. The main challenge here is that string type variables aren't synthesizable (even if they are, they probably will too be inefficient to be practical). 

# Instruction set
| Opcode | Instruction |   Syntax   | Effect of Instruction                                                                                                |
| :----: | :---------: | :--------: | -------------------------------------------------------------------------------------------------------------------- |
|    0   |    `0000`   |    `NOP`   | No operation; do nothing.                                                                                            |
|    1   |    `0001`   |   `INPUT`  | Load input into register **A**. |
|    2   |    `0010`   |  `OUTPUT`  | Move register **A** to the output register.                                                                          |
|    3   |    `0011`   | `MOV B, A` | Move the value in register **A** into register **B**.                                                                |
|    4   |    `0100`   |    `SHL`   | Left shift the value in register **A** by 1 bit.                                                                     |
|    5   |    `0101`   |    `SHR`   | Right shift the value in register **A** by 1 bit.                                                                    |
|    6   |    `0110`   |   `INC A`  | Increment the value in register **A** by 1.                                                                          |
|    7   |    `0111`   |   `INC B`  | Increment the value in register **B** by 1.                                                                          |
|    8   |    `1000`   | `ADD A, B` | Add register **B** to register **A** and store the result in register **A**.                                         |
|    9   |    `1001`   | `SUB A, B` | Subtract register **B** from register **A** and store the result in register **A**.                                  |
|   10   |    `1010`   | `AND A, B` | Perform a bitwise AND of registers **A** and **B**, storing the result in register **A**.                            |
|   11   |    `1011`   |  `OR A, B` | Perform a bitwise OR of registers **A** and **B**, storing the result in register **A**.                             |
