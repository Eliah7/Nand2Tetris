// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/04/Fill.asm

// Runs an infinite loop that listens to the keyboard input.
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel;
// the screen should remain fully black as long as the key is pressed. 
// When no key is pressed, the program clears the screen, i.e. writes
// "white" in every pixel;
// the screen should remain fully clear as long as no key is pressed.

// Put your code here.

// main loop

@SCREEN
D=A
@s
M=D

D=0
@i
M=D

@8192
D=A
@n 
M=D

@KBD
D=M
@LOOPWHITE
D;JEQ

@LOOPBLACK
D;JNE

(LOOPBLACK) // black loop
    @i
    D=M
    @n
    D=D-M
    @ENDBLACK
    D;JEQ

    @s
    A=M
    M=-1
    
    @s
    M=M+1

    @i
    M=M+1

    @LOOPBLACK
    0;JEQ

(ENDBLACK)
    @SCREEN
    D=A
    @s
    M=D

    D=0
    @i
    M=D

    @KBD
    D=M
    @LOOPBLACK
    D;JNE

    @LOOPWHITE
    D;JEQ


(LOOPWHITE) // white loop
    @i
    D=M
    @n
    D=D-M
    @ENDWHITE
    D;JEQ

    @s
    A=M
    M=0
    
    @s
    M=M+1

    @i
    M=M+1

    @LOOPWHITE
    0,JEQ

(ENDWHITE)
    @SCREEN
    D=A
    @s
    M=D

    D=0
    @i
    M=D

    @KBD
    D=M
    @LOOPBLACK
    D;JNE

    @LOOPWHITE
    D;JEQ
    