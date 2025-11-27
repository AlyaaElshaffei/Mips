.data
A:  .word 4
B:  .word 6
msg: .asciiz "Result = "

.text
.globl main

compute:
    addu $sp, $sp, -4
    sw   $s0, 0($sp)

    addu $s0, $a0, $a1
    sll  $v0, $s0, 1

    lw   $s0, 0($sp)
    addu $sp, $sp, 4
    jr   $ra

main:
    # Load data
    lw   $t0, A
    lw   $t1, B

    # Save caller-saved registers t0, t1
    addu $sp, $sp, -8
    sw   $t0, 0($sp)
    sw   $t1, 4($sp)

    # Call compute
    move $a0, $t0
    move $a1, $t1
    jal  compute
    move $t2, $v0   # save result

    # Restore caller-saved
    lw   $t0, 0($sp)
    lw   $t1, 4($sp)
    addu $sp, $sp, 8

    # Print result
    li $v0, 4
    la $a0, msg
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 10
    syscall
