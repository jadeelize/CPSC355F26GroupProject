define(fp, x29)
define(lr, x30)
define(grid_r, x19)//Define variables 
define(ptr_r, x20)
define(k_r, w21)
define(row_r, w22)
define(col_r, w23)
define(px_r, w24)
define(py_r, w25)
define(f_r, w26)

//Size of the maze 
define(ROWS, 11)
define(COLS, 11)
define(FOSSILTOTAL, 4)
     

.data
fmt_cell:   .string "%4c"//Strings for input and output 
fmt_nl: .string "\n"
fmt_dir: .string "Pick a direction to move (W/A/S/D)\n"
fmt_found: .string "You found a fossil!\n"
fmt_encounter: .string "ENCOUNTER\n"

fmt_in: .string "%s"

horizontalWalls:
    .word 2, 1, 2
    .word 2, 6, 8
    .word 4, 2, 3
    .word 4, 6, 8
    .word 6, 4, 6
    .word 8, 2, 4
    .word 8, 6, 7
    .word 10, 1, 2

verticalWalls:
    .word 2, 6, 7
    .word 4, 2, 5
    .word 6, 1, 1
    .word 6, 5, 5
    .word 8, 6, 10

.bss
.align 4
n_m: .skip 4
n2_m: .skip 4

grid:       .skip ROWS * COLS * 4     //Space for the maze    

.text
        .balign 4
        .global main
main:
        stp     fp, lr, [sp, -16]!
        mov     fp, sp

        mov px_r, 1//Player starting location
        mov py_r, 1
        mov f_r, 0
        ldr     grid_r, =grid//Get location of the maze 

        //INTRO TEXT GOES HERE 

        mov     row_r, 0//Start at row 0
        b       row_check
row_body:
        mov     col_r, 0//Start at column zero 
        b       col_check
col_body:
        mov     w9, COLS
        madd    w10, row_r, w9, col_r//Get offset  

        // Upper boundary     
        cmp row_r, 0//If at the top edge
        b.eq addHorizontalWall//Add a wall

        // Lower boundary
        mov w0, ROWS
        sub w1, w0, 1
        cmp row_r, w1//If at the bottom edge
        b.eq addHorizontalWall//Add a wall

        // Left boundary
        cmp col_r, 0//If at the left edge 
        b.eq addVerticalWall//Add a wall 

        // Right boundary
        mov w0, COLS
        sub w1, w0, 1
        cmp col_r, w1//If at the right edge
        b.eq addVerticalWall//Add a wall


        ldr x11, =horizontalWalls 
        ldr x12, =verticalWalls 
        mov w13, 0 // array counter
        mov w14, 0 // array counter
        // Inner horizontal walls
        innerHorizontalWalls:
            cmp w13, 8 // when array counter >= number of horizontal walls, add vertical walls
            b.ge innerVerticalWalls

            ldr w15, [x11] // row number
            ldr w16, [x11, 4] // starting column number
            ldr w17, [x11, 8] // ending column number

            cmp row_r, w15
            b.ne nextHorizontalWall 
            cmp col_r, w16
            b.lt nextHorizontalWall
            cmp col_r, w17
            b.le addHorizontalWall
        nextHorizontalWall:
            add x11, x11, 12 // check next horizontal wall position
            add w13, w13, 1 // increment array counter by 1
            b innerHorizontalWalls
            
        // Inner vertical walls
        innerVerticalWalls:
            cmp w14, 5 // when array counter >= number of vertical  walls, all walls are added
            b.ge addSpace

            ldr w15, [x12] // column number
            ldr w16, [x12, 4] // starting row number
            ldr w17, [x12, 8] // ending row number

            cmp col_r, w15
            b.ne nextVerticalWall
            cmp row_r, w16
            b.lt nextVerticalWall
            cmp row_r, w17
            b.le addVerticalWall
        nextVerticalWall:
            add x12, x12, 12
            add w14, w14, 1
            b innerVerticalWalls

        b addSpace//Otherwise add a empty space 

addSpace:
        mov w1, '-'//Character for empty space
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

addVerticalWall:
        mov w1, '#'//Character for vertical wall
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

addHorizontalWall:
        mov w1, '#'//Character for horzontal wall
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

fossilInsert:
        //All fossil values are powers of 2 so can be used as flags 
        mov w1, 1//First fossil value
        mov x2, 18//Location of first fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Second fossil value
        mov x2, 60//Location of second fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Third fossil value
        mov x2, 63//Location of the thrid fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Forth fossil value
        mov x2, 101//Location of forth fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory 
        // mov w1, 16//Forth fossil value
        // mov x2, 101//Location of forth fossil
        // str w1, [grid_r, x2, lsl 2]//Change that spot in memory 


addDone:
        mov w0, 'x'//Value for player marker
        mov w2, COLS
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that spot in memory
        add     col_r, col_r, 1
col_check:
        cmp     col_r, COLS//Check if reached the end of the maze
        b.lt    col_body
        add     row_r, row_r, 1//Walk over the maze
row_check:
        cmp     row_r, ROWS//Check if reached the end of the maze
        b.lt    row_body


        mov     ptr_r, grid_r//Set pointer to start
        mov     k_r, 0
        b       walk_check//Check if finished printing 
walk_body:
        ldr     x0, =fmt_cell
        ldr     w1, [ptr_r], 4   //Get the value of that location   
        cmp w1, 'E'
        b.eq floor
        b notFloor
floor:
        mov w1, '-'
notFloor:      
        bl      printf//Print it out
        add     k_r, k_r, 1//Current tally

        mov     w9, COLS
        sdiv    w10, k_r, w9
        msub    w10, w10, w9, k_r           
        cmp     w10, 0
        b.ne    walk_check //If at end                 
        ldr     x0, =fmt_nl//Print new line 
        bl      printf
walk_check:
        cmp     k_r, ROWS * COLS//Check if printed whole maze
        b.lt    walk_body//Loop back

loop:
        ldr     x0, =fmt_dir//Print out input prompt 
        bl      printf
        ldr     x0, =fmt_in//Get input 
        ldr     x1, =n_m
        bl scanf
        ldr x9, =n_m
        ldr x27, [x9]
        cmp x27, 'W'//Find which direction
        b.eq north
        cmp x27, 'S'
        b.eq south
        cmp x27, 'D'
        b.eq east
        cmp x27, 'A'
        b.eq west
        cmp x27, 'E'//End game 
        b.eq doneGame
        b loop//If other value, try again

fossilCheck:
        mov w2, COLS
        madd w1, py_r, w2, px_r//Get offset
        ldr w28, [grid_r, w1, sxtw 2]//Get value of current player location
        cmp w28, '-'//Check if not an empty space
        b.lt addFossil//If not empty, then is fossil
        cmp w28, 'E'
        b.eq encounter
      
        b back//Go back
addFossil:
        add f_r, f_r,  w28//Add to fossil collection
        ldr x0, =fmt_found//Print out found message 
        bl printf
        cmp f_r, FOSSILTOTAL//If all fossils found 
        b.eq openExit//Open the exit
        b back//Go back

        //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ENCOUNTER CODE STARTS HERE!! ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
encounter:
        ldr x0, =fmt_encounter//Encounter code here 
        bl printf 
        b back

openExit:
        mov w1, '-'
        mov x2, 3
        str w1, [grid_r, x2, lsl 2]//Set exit to open space to open
back:
        cmp x27, 'W'//Check which direction came from and go back to it
        b.eq north2
        cmp x27, 'S'
        b.eq south2
        cmp x27, 'D'
        b.eq east2
        cmp x27, 'A'
        b.eq west2

north:
        sub py_r, py_r, 1//Move player location
        cmp py_r, 0//Check if in through exit 
        b.lt doneGame//If so, game is finished 
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq nFix//Cancel out move
        b fossilCheck//Check for fossil
north2:
        mov w2, COLS
        mov w0, '-'
        add w3, py_r, 1
        madd w1, w3, w2, px_r//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for new player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze 

nFix:
        add py_r, py_r, 1//Revert movement
        b loop//Loop back up

south:
        add py_r, py_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq sFix//Cancel out move 
        b fossilCheck//Check for fossil
south2:
        mov w2, COLS
        mov w0, '-'
        sub w3, py_r, 1
        madd w1, w3, w2, px_r//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to an empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze
sFix:
        sub py_r, py_r, 1//Revert movement 
        b loop//Loop back up
east:
        add px_r, px_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq eFix//Cancel out move
        b fossilCheck//Check for fossil
east2:
        mov w2, COLS
        mov w0, '-'
        sub w3, px_r, 1
        madd w1, py_r, w2, w3//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to an empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze 
eFix:
        sub px_r, px_r, 1//Revert movment 
        b loop//Loop back
west:
        sub px_r, px_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq wFix//Cancel ouSt move
        b fossilCheck//Check for fossil
west2:
        mov w2, COLS
        mov w0, '-'
        add w3, px_r, 1
        madd w1, py_r, w2, w3//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change were player was to an empty space
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze
wFix:
        add px_r, px_r, 1//Revert movement 
        b loop//Loop back up

doneGame:

        //ENDING TEXT GOES HERE

        mov     w0, 0//Finish game and return 
        ldp     fp, lr, [sp], 16
        ret 
             

define(fp, x29)
define(lr, x30)
define(grid_r, x19)//Define variables 
define(ptr_r, x20)
define(k_r, w21)
define(row_r, w22)
define(col_r, w23)
define(px_r, w24)
define(py_r, w25)
define(f_r, w26)

//Size of the maze 
define(ROWS, 11)
define(COLS, 11)
define(FOSSILTOTAL, 4)
     

.data
fmt_cell:   .string "%4c"//Strings for input and output 
fmt_nl: .string "\n"
fmt_dir: .string "Pick a direction to move (W/A/S/D)\n"
fmt_found: .string "You found a fossil!\n"
fmt_encounter: .string "ENCOUNTER\n"

fmt_in: .string "%s"

horizontalWalls:
    .word 2, 1, 2
    .word 2, 6, 8
    .word 4, 2, 3
    .word 4, 6, 8
    .word 6, 4, 6
    .word 8, 2, 4
    .word 8, 6, 7
    .word 10, 1, 2

verticalWalls:
    .word 2, 6, 7
    .word 4, 2, 5
    .word 6, 1, 1
    .word 6, 5, 5
    .word 8, 6, 10

.bss
.align 4
n_m: .skip 4
n2_m: .skip 4

grid:       .skip ROWS * COLS * 4     //Space for the maze    

.text
        .balign 4
        .global main
main:
        stp     fp, lr, [sp, -16]!
        mov     fp, sp

        mov px_r, 1//Player starting location
        mov py_r, 1
        mov f_r, 0
        ldr     grid_r, =grid//Get location of the maze 

        //INTRO TEXT GOES HERE 

        mov     row_r, 0//Start at row 0
        b       row_check
row_body:
        mov     col_r, 0//Start at column zero 
        b       col_check
col_body:
        mov     w9, COLS
        madd    w10, row_r, w9, col_r//Get offset  

        // Upper boundary     
        cmp row_r, 0//If at the top edge
        b.eq addHorizontalWall//Add a wall

        // Lower boundary
        mov w0, ROWS
        sub w1, w0, 1
        cmp row_r, w1//If at the bottom edge
        b.eq addHorizontalWall//Add a wall

        // Left boundary
        cmp col_r, 0//If at the left edge 
        b.eq addVerticalWall//Add a wall 

        // Right boundary
        mov w0, COLS
        sub w1, w0, 1
        cmp col_r, w1//If at the right edge
        b.eq addVerticalWall//Add a wall


        ldr x11, =horizontalWalls 
        ldr x12, =verticalWalls 
        mov w13, 0 // array counter
        mov w14, 0 // array counter
        // Inner horizontal walls
        innerHorizontalWalls:
            cmp w13, 8 // when array counter >= number of horizontal walls, add vertical walls
            b.ge innerVerticalWalls

            ldr w15, [x11] // row number
            ldr w16, [x11, 4] // starting column number
            ldr w17, [x11, 8] // ending column number

            cmp row_r, w15
            b.ne nextHorizontalWall 
            cmp col_r, w16
            b.lt nextHorizontalWall
            cmp col_r, w17
            b.le addHorizontalWall
        nextHorizontalWall:
            add x11, x11, 12 // check next horizontal wall position
            add w13, w13, 1 // increment array counter by 1
            b innerHorizontalWalls
            
        // Inner vertical walls
        innerVerticalWalls:
            cmp w14, 5 // when array counter >= number of vertical  walls, all walls are added
            b.ge addSpace

            ldr w15, [x12] // column number
            ldr w16, [x12, 4] // starting row number
            ldr w17, [x12, 8] // ending row number

            cmp col_r, w15
            b.ne nextVerticalWall
            cmp row_r, w16
            b.lt nextVerticalWall
            cmp row_r, w17
            b.le addVerticalWall
        nextVerticalWall:
            add x12, x12, 12
            add w14, w14, 1
            b innerVerticalWalls

        b addSpace//Otherwise add a empty space 

addSpace:
        mov w1, '-'//Character for empty space
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

addVerticalWall:
        mov w1, '#'//Character for vertical wall
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

addHorizontalWall:
        mov w1, '#'//Character for horzontal wall
        str     w1, [grid_r, w10, sxtw 2]//Change that spot in memory
        b fossilInsert

fossilInsert:
        //All fossil values are powers of 2 so can be used as flags 
        mov w1, 1//First fossil value
        mov x2, 18//Location of first fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Second fossil value
        mov x2, 60//Location of second fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Third fossil value
        mov x2, 63//Location of the thrid fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory
        mov w1, 1//Forth fossil value
        mov x2, 101//Location of forth fossil
        str w1, [grid_r, x2, lsl 2]//Change that spot in memory 
        // mov w1, 16//Forth fossil value
        // mov x2, 101//Location of forth fossil
        // str w1, [grid_r, x2, lsl 2]//Change that spot in memory 


addDone:
        mov w0, 'x'//Value for player marker
        mov w2, COLS
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that spot in memory
        add     col_r, col_r, 1
col_check:
        cmp     col_r, COLS//Check if reached the end of the maze
        b.lt    col_body
        add     row_r, row_r, 1//Walk over the maze
row_check:
        cmp     row_r, ROWS//Check if reached the end of the maze
        b.lt    row_body


        mov     ptr_r, grid_r//Set pointer to start
        mov     k_r, 0
        b       walk_check//Check if finished printing 
walk_body:
        ldr     x0, =fmt_cell
        ldr     w1, [ptr_r], 4   //Get the value of that location   
        cmp w1, 'E'
        b.eq floor
        b notFloor
floor:
        mov w1, '-'
notFloor:      
        bl      printf//Print it out
        add     k_r, k_r, 1//Current tally

        mov     w9, COLS
        sdiv    w10, k_r, w9
        msub    w10, w10, w9, k_r           
        cmp     w10, 0
        b.ne    walk_check //If at end                 
        ldr     x0, =fmt_nl//Print new line 
        bl      printf
walk_check:
        cmp     k_r, ROWS * COLS//Check if printed whole maze
        b.lt    walk_body//Loop back

loop:
        ldr     x0, =fmt_dir//Print out input prompt 
        bl      printf
        ldr     x0, =fmt_in//Get input 
        ldr     x1, =n_m
        bl scanf
        ldr x9, =n_m
        ldr x27, [x9]
        cmp x27, 'W'//Find which direction
        b.eq north
        cmp x27, 'S'
        b.eq south
        cmp x27, 'D'
        b.eq east
        cmp x27, 'A'
        b.eq west
        cmp x27, 'E'//End game 
        b.eq doneGame
        b loop//If other value, try again

fossilCheck:
        mov w2, COLS
        madd w1, py_r, w2, px_r//Get offset
        ldr w28, [grid_r, w1, sxtw 2]//Get value of current player location
        cmp w28, '-'//Check if not an empty space
        b.lt addFossil//If not empty, then is fossil
        cmp w28, 'E'
        b.eq encounter
      
        b back//Go back
addFossil:
        add f_r, f_r,  w28//Add to fossil collection
        ldr x0, =fmt_found//Print out found message 
        bl printf
        cmp f_r, FOSSILTOTAL//If all fossils found 
        b.eq openExit//Open the exit
        b back//Go back

        //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ENCOUNTER CODE STARTS HERE!! ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
encounter:
        ldr x0, =fmt_encounter//Encounter code here 
        bl printf 
        b back

openExit:
        mov w1, '-'
        mov x2, 3
        str w1, [grid_r, x2, lsl 2]//Set exit to open space to open
back:
        cmp x27, 'W'//Check which direction came from and go back to it
        b.eq north2
        cmp x27, 'S'
        b.eq south2
        cmp x27, 'D'
        b.eq east2
        cmp x27, 'A'
        b.eq west2

north:
        sub py_r, py_r, 1//Move player location
        cmp py_r, 0//Check if in through exit 
        b.lt doneGame//If so, game is finished 
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq nFix//Cancel out move
        b fossilCheck//Check for fossil
north2:
        mov w2, COLS
        mov w0, '-'
        add w3, py_r, 1
        madd w1, w3, w2, px_r//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for new player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze 

nFix:
        add py_r, py_r, 1//Revert movement
        b loop//Loop back up

south:
        add py_r, py_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq sFix//Cancel out move 
        b fossilCheck//Check for fossil
south2:
        mov w2, COLS
        mov w0, '-'
        sub w3, py_r, 1
        madd w1, w3, w2, px_r//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to an empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze
sFix:
        sub py_r, py_r, 1//Revert movement 
        b loop//Loop back up
east:
        add px_r, px_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq eFix//Cancel out move
        b fossilCheck//Check for fossil
east2:
        mov w2, COLS
        mov w0, '-'
        sub w3, px_r, 1
        madd w1, py_r, w2, w3//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change where player was to an empty space 
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze 
eFix:
        sub px_r, px_r, 1//Revert movment 
        b loop//Loop back
west:
        sub px_r, px_r, 1//Move player location
        mov w2, COLS
        madd w1, py_r, w2, px_r
        ldr w0, [grid_r, w1, sxtw 2]//Get current player location
        cmp w0, '#'//If is a wall
        b.eq wFix//Cancel ouSt move
        b fossilCheck//Check for fossil
west2:
        mov w2, COLS
        mov w0, '-'
        add w3, px_r, 1
        madd w1, py_r, w2, w3//Get offset for prev player location
        str w0, [grid_r, w1, sxtw 2]//Change were player was to an empty space
        mov w0, 'x'
        madd w1, py_r, w2, px_r//Get offset for current player location
        str w0, [grid_r, w1, sxtw 2]//Change that to player marker 
        b addDone//Loop back to print out new state of maze
wFix:
        add px_r, px_r, 1//Revert movement 
        b loop//Loop back up

doneGame:

        //ENDING TEXT GOES HERE

        mov     w0, 0//Finish game and return 
        ldp     fp, lr, [sp], 16
        ret 
             

