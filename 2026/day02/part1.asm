.globl _main

_main:
    sub sp,  sp, #16 // give ourselves some stack space for printf
    str xzr, [sp]    // initialize running total
    str xzr, [sp, 8]

Lread:
    bl _getchar // read character from stdin
    cmp w0, #0  // check for nil (eof)
    b.lt Ldone  // if eof (lt 0) jump to exit
    cmp w0, #10 // skip newline
    b.eq Lread

    // call function
    ldr x1, [sp, #8] // load the previous character's value
    bl Lstep // stack has x0 (the character), x1 (the previous character's value)
    ldr x8, [sp]
    add x8, x8, x0 // increase the running total
    str x8, [sp] // store the running total to sp
    str x2, [sp, #8] // store the now previous character's value to sp+8
    b Lread // return

Ldone:
    adrp x0, Lformat@PAGE
    add x0, x0, Lformat@PAGEOFF
    bl _printf // call printf

    mov x0, #0
    bl _exit

// R: 0, O: 1, Y: 2, G: 3, B: 4, V: 5
// R:82, O:79, Y:89, G:71, B:66, V:86
Lstep: // x0 has the current character, x1 has the previous character's value or zero. we expect the increment to end up in x0 and the current char's value in x2
    mov x2, #0 // store the index value of the letter
    cmp x0, #114
    b.eq Lcr
    cmp x0, #111
    b.eq Lo
    cmp x0, #121
    b.eq Ly
    cmp x0, #103
    b.eq Lg
    cmp x0, #98
    b.eq Lb
    cmp x0, #118
    b.eq Lv
Lset:
    sub x3, x2, x1 // x2 - x1 = x3
    // 0 means move 6, 1 means move 1, -1 means move 5
    cmp x3, #1
    b.lt Lneg
    mov x0, x3 // put step in x0 as expected
    ret
Lneg:
    mov x4, #6
    add x0, x4, x3
    ret

Lcr:
    mov x2, #0
    b Lset
Lo:
    mov x2, #1
    b Lset
Ly:
    mov x2, #2
    b Lset
Lg:
    mov x2, #3
    b Lset
Lb:
    mov x2, #4
    b Lset
Lv:
    mov x2, #5
    b Lset


.section __TEXT,__cstring,cstring_literals
Lformat:
    .asciz "%d\n"
