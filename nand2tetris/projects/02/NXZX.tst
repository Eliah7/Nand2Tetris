// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/02/Add16.tst

load NXZX.hdl,
output-file NXZX.out,
compare-to NXZX.cmp,
output-list x%B1.16.1 zx%B1.1.1 nx%B1.1.1 out%B1.16.1;

set x %B0000000000000000,
set nx 0,
set zx 0,
eval,
output;

set x %B0000000000000000,
set nx 1,
set zx 0,
eval,
output;

set x %B0000000000000000,
set nx 1,
set zx 1,
eval,
output;

set x %B1111111111111111,
set nx 0,
set zx 0,
eval,
output;

set x %B1111111111111111,
set nx 1,
set zx 0,
eval,
output;

set x %B1111111111111111,
set nx 1,
set zx 1,
eval,
output;

set x %B1010101010101010,
set nx 0,
set zx 0,
eval,
output;

set x %B1010101010101010,
set nx 1,
set zx 0,
eval,
output;

set x %B0011110011000011,
set nx 0,
set zx 1,
eval,
output;

set x %B0001001000110100,
set nx 0,
set zx 1,
eval,
output;
