// Draw a 32-pixel wide, 20-pixel tall box starting at row 5
// Check the keyboard before writing every screen word.

(LOOP)
@16544
D=A
@addr
M=D

@20
D=A
@rows
M=D

(ROW)
@2
D=A
@cols
M=D

(WORD)
// Check keyboard continuously
@KBD
D=M
@BLACK
D;JGT

// No key pressed: write white
@color
M=0
@WRITE
0;JMP

(BLACK)
// Key pressed: write black
@color
M=-1

(WRITE)
// Write the selected colour
@color
D=M
@addr
A=M
M=D

// Move to the next 16-pixel word
@addr
M=M+1

@cols
M=M-1
D=M
@WORD
D;JGT

// Move to the next screen row
@30
D=A
@addr
M=D+M

@rows
M=M-1
D=M
@ROW
D;JGT

// Repeat the entire process
@LOOP
0;JMP
