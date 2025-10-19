// Adds two numbers in RAM[2] = RAM[0] + RAM 1

@0
D=M

@1
D=M+D

@2
M=D

(END)
@END
0;JMP