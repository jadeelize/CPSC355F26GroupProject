define(fp, x29)
define(lr, x30)
define(grid_r, x19)
define(ptr_r, x20)
define(k_r, w21)
define(row_r, w22)
define(col_r, w23)
define(px_r, w24)
define(py_r, w25)

define(ROWS, 5)
define(COLS, 5)

pick_off = ((2 * COLS) + 3) * 4          

.data
fmt_cell:   .string "%4d"
fmt_nl: .string "\n"
fmt_dir: .string "Pick a direction to move (N/S/E/W)\n"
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
        b addDone

addWall:
        mov w1, '|'
        str     w1, [grid_r, w10, SXTW 2]
        b addDone

addDone:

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
        ldr x26, [x1]
        cmp x26, 'N'
        b.eq north
        cmp x26, 'S'
        b.eq south
        cmp x26, 'E'
        b.eq east
        cmp x26, 'W'
        b.eq west
        cmp x26, 'D'
        b.eq doneGame

north:
        sub py_r, py_r, 1
        cmp py_r, 0
        b.ne loop
        add py_r, py_r, 1
        b loop

south:
        add py_r, py_r, 1
        subs x1, ROWS, 1
        cmp py_r, x1
        b.ne loop
        sub py_r, py_r, 1
        b loop
east:
        add px_r, px_r, 1
        subs x1, COLS, 1
        cmp px_r, x1
        b.ne loop
        sub px_r, px_r, 1
        b loop
west:
        sub px_r, px_r, 1
        cmp px_r, 0
        b.ne loop
        add px_r, px_r, 1
        b loop

movePlayer:


doneGame:
        mov     w0, 0
        ldp     fp, lr, [sp], 16
        ret
        