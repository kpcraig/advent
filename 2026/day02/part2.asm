// I think the result here is that it's 6 * #r + 6 * (#v - 1) + 6 * (#b - 1) + etc, plus 25
// this doesn't work if there is a letter missing, but in a long enough input every letter probably appears once.
.globl _main

_main:
    sub sp,  sp, #128 // give ourselves some stack space
    str xzr, [sp]
    str xzr, [sp, #8]
    str xzr, [sp, #16]
    str xzr, [sp, #24]
    str xzr, [sp, #32]
    str xzr, [sp, #40]

Lread:
    bl _getchar // read character from stdin
    ldr x1, [sp]
    ldr x2, [sp, #8]
    ldr x3, [sp, #16]
    ldr x4, [sp, #24]
    ldr x5, [sp, #32]
    ldr x6, [sp, #40]
    cmp w0, #0  // check for nil (eof)
    b.lt Ldone  // if eof (lt 0) jump to exit
    cmp w0, #10 // skip newline
    b.eq Lread

    cmp x0, #114 // r
    b.eq Lcr

    cmp x0, #111 // o
    b.eq Lo

    cmp x0, #121 // y
    b.eq Ly

    cmp x0, #103 // g
    b.eq Lg

    cmp x0, #98  // b
    b.eq Lb

    cmp x0, #118 // v
    b.eq Lv
Lset:
    str x1, [sp]
    str x2, [sp, #8]
    str x3, [sp, #16]
    str x4, [sp, #24]
    str x5, [sp, #32]
    str x6, [sp, #40]
    b Lread

Lcr:
    add x1, x1, #1
    b Lset
Lo:
    add x2, x2, #1
    b Lset
Ly:
    add x3, x3, #1
    b Lset
Lg:
    add x4, x4, #1
    b Lset
Lb:
    add x5, x5, #1
    b Lset
Lv:
    add x6, x6, #1
    b Lset


Ldone:
    mov x0, #0
    mov x7, #6
    mov x8, #-6
    // x9 = 6 * #r
    mul x9, x1, x7
    add x0, x0, x9

    //   x9 = #o * 6 - 6
    madd x9, x2, x7, x8
    add x0, x0, x9
    //   x9 = #y * 6 - 6
    madd x9, x3, x7, x8
    add x0, x0, x9
    //   x9 = #g * 6 - 6
    madd x9, x4, x7, x8
    add x0, x0, x9
    //   x9 = #b * 6 - 6
    madd x9, x5, x7, x8
    add x0, x0, x9
    //   x9 = #v * 6 - 6
    madd x9, x6, x7, x8
    add x0, x0, x9
    // add the first of each oygbv
    add x0, x0, #25
    str x0, [sp]
    adrp x0, Lformat@PAGE
    add x0, x0, Lformat@PAGEOFF
    bl _printf // call printf
    mov x0, #0
    bl _exit

.section __TEXT,__cstring,cstring_literals
Lformat:
    .asciz "%d\n"
