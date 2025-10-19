// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/02/Add16.tst

load And16To1.hdl,
output-file And16To1.out,
compare-to And16To1.cmp,
output-list x%B1.16.1 a%B1.1.1 out%B1.16.1;

set x %B0000000000000000,
set a 0,
eval,
output;

set x %B0000000000000000,
set a 1,
eval,
output;

set x %B1111111111111111,
set a 0,
eval,
output;

set x %B1010101010101010,
set a 1,
eval,
output;

set x %B0011110011000011,
set a 0,
eval,
output;

set x %B0001001000110100,
set a 1,
eval,
output;
