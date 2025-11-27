.data
space :.asciiz " "


.text
main:
    addi $t0,$0,1
    addi $t1,$0,11
if:
    beq $t0,$t1,end
    j loop

loop:
    move $a0,$t0
    li $v0,1
    syscall
    li $v0, 4
    la $a0,space
    syscall
    addi $t0,1
    j if


end:
    li $v0,10
    syscall
