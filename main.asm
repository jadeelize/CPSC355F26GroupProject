define(fp, x29)
define(lr, x30)
define(grid_r, x19)
define(ptr_r, x20)
define(k_r, w21)
define(row_r, w22)
define(col_r, w23)
define(px_r, w24)
define(py_r, w25)
define(f_r, w26)

define(ROWS, 7)
define(COLS, 7)

pick_off = ((2 * COLS) + 3) * 4          

.data
fmt_cell:   .string "%4d"
fmt_nl: .string "\n"
fmt_dir: .string "Pick a direction to move (N/S/E/W)\n"
fmt_found: .string "You found a fossil!\n"
fmt_in: .string "%s"

.bss
.align 4
n_m: .skip 4
grid:       .skip ROWS * COLS * 4         

.text
        .balign 4
        .global main
main:
        stp     fp, lr, [sp, -16]!
        mov     fp, sp

        mov px_r, 1
        mov py_r, 1
        ldr     grid_r, =grid

        mov     row_r, 0
        b       row_check
row_body:
        mov     col_r, 0
        b       col_check
col_body:
        mov     w9, COLS
        madd    w10, row_r, w9, col_r       
        mov     w11, 10
        cmp row_r, 0
        b.eq addWall
        mov x0, ROWS
        sub x1, x0, 1
        cmp row_r, x1
        b.eq addWall
        cmp col_r, 0
        b.eq addWall
        mov x0, COLS
        sub x1, x0, 1
        cmp col_r, x1
        b.eq addWall
        b addSpace
addSpace:
        mov w1, '.'
        str     w1, [grid_r, w10, SXTW 2]
        b fossilInsert

addWall:
        mov w1, '|'
        str     w1, [grid_r, w10, SXTW 2]
        b fossilInsert

fossilInsert:
        mov w1, 1
        mov x2, 15
        str w1, [grid_r, x2, lsl 2]
        mov w1, 2
        mov x2, 18
        str w1, [grid_r, x2, lsl 2]
        mov w1, 4
        mov x2, 25
        str w1, [grid_r, x2, lsl 2]
        mov w1, 8
        mov x2, 31
        str w1, [grid_r, x2, lsl 2]

addDone:
        mov w0, 'x'
        mov x2, COLS
        madd x1, py_r, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        add     col_r, col_r, 1
col_check:
        cmp     col_r, COLS
        b.lt    col_body
        add     row_r, row_r, 1
row_check:
        cmp     row_r, ROWS
        b.lt    row_body


        mov     ptr_r, grid_r
        mov     k_r, 0
        b       walk_check
walk_body:
        ldr     x0, =fmt_cell
        ldr     w1, [ptr_r], 4             
        bl      printf
        add     k_r, k_r, 1

        mov     w9, COLS
        sdiv    w10, k_r, w9
        msub    w10, w10, w9, k_r           
        cmp     w10, 0
        b.ne    walk_check                  
        ldr     x0, =fmt_nl
        bl      printf
walk_check:
        cmp     k_r, ROWS * COLS
        b.lt    walk_body

loop:
        ldr     x0, =fmt_dir
        bl      printf
        ldr     x0, =fmt_in
        bl scanf
        ldr x27, [x1]
        cmp x27, 'N'
        b.eq north
        cmp x27, 'S'
        b.eq south
        cmp x27, 'E'
        b.eq east
        cmp x27, 'W'
        b.eq west
        cmp x27, 'D'
        b.eq doneGame
        b loop

fossilCheck:
        mov x2, COLS
        madd x1, py_r, x2, px_r
        ldr w0, [grid_r, x1, lsl 2]
        cmp w0, '.'
        b.ne addFossil
      
        b back
addFossil:
        add f_r, f_r,  w0
        ldr x0, =fmt_found
        bl printf
        cmp f_r, 15
        b.eq openExit
        b back
openExit:
        mov w1, '.'
        mov x2, 3
        str w1, [grid_r, x2, lsl 2]
back:
        cmp x27, 'N'
        b.eq north2
        cmp x27, 'S'
        b.eq south2
        cmp x27, 'E'
        b.eq east2
        cmp x27, 'W'
        b.eq west2

north:
        sub py_r, py_r, 1
        cmp py_r, 0
        b.lt doneGame
        mov x2, COLS
        madd x1, py_r, x2, px_r
        ldr w0, [grid_r, x1, lsl 2]
        cmp x0, '|'
        b.eq nFix
        b fossilCheck
north2:
        mov x2, COLS
        mov w0, '.'
        add x3, py_r, 1
        madd x1, x3, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        mov w0, 'x'
        madd x1, py_r, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        b addDone

nFix:
        add py_r, py_r, 1
        b loop

south:
        add py_r, py_r, 1
        mov x2, COLS
        madd x1, py_r, x2, px_r
        ldr w0, [grid_r, x1, lsl 2]
        cmp w0, '|'
        b.eq sFix
        b fossilCheck
south2:
        mov x2, COLS
        mov w0, '.'
        sub x3, py_r, 1
        madd x1, x3, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        mov w0, 'x'
        madd x1, py_r, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        b addDone
sFix:
        sub py_r, py_r, 1
        b loop
east:
        add px_r, px_r, 1
        mov x2, COLS
        madd x1, py_r, x2, px_r
        ldr w0, [grid_r, x1, lsl 2]
        cmp x0, '|'
        b.eq eFix
        b fossilCheck
east2:
        mov x2, COLS
        mov w0, '.'
        sub x3, px_r, 1
        madd x1, py_r, x2, x3
        str w0, [grid_r, x1, lsl 2]
        mov w0, 'x'
        madd x1, py_r, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        b addDone
eFix:
        sub px_r, px_r, 1
        b loop
west:
        sub px_r, px_r, 1
        mov x2, COLS
        madd x1, py_r, x2, px_r
        ldr w0, [grid_r, x1, lsl 2]
        cmp x0, '|'
        b.eq wFix
        b fossilCheck
west2:
        mov x2, COLS
        mov w0, '.'
        add x3, px_r, 1
        madd x1, py_r, x2, x3
        str w0, [grid_r, x1, lsl 2]
        mov w0, 'x'
        madd x1, py_r, x2, px_r
        str w0, [grid_r, x1, lsl 2]
        b addDone
wFix:
        add px_r, px_r, 1
        b loop



doneGame:
        mov     w0, 0
        ldp     fp, lr, [sp], 16
        ret