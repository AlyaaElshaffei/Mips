.data
prompt:     .asciiz "Enter a number: "
result_msg: .asciiz "Fibonacci = "

.text
main:
    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 5
    syscall
    move $a0, $v0

    jal fib
    move $t0, $v0

    li $v0, 4
    la $a0, result_msg
    syscall

    li $v0, 1
    move $a0, $t0
    syscall

    li $v0, 10
    syscall

fib:
    ble $a0, 1, fib_base

    addi $sp, $sp, -12
    sw   $ra, 8($sp)
    sw   $a0, 4($sp)

    addi $a0, $a0, -1
    jal fib
    move $t1, $v0
    sw   $t1, 0($sp)

    lw   $a0, 4($sp)
    addi $a0, $a0, -2
    jal fib
    move $t2, $v0

    lw   $t1, 0($sp)
    lw   $ra, 8($sp)
    addi $sp, $sp, 12

    add $v0, $t1, $t2
    jr $ra

fib_base:
    move $v0, $a0
    jr $ra
