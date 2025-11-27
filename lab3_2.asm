fact:
    li $t0,1
    li $t1,1

for:
    bgt $t0,$a1,endfor
    mul $t1,$t1,$t0
    addi $t0,$t0,1
    j for
endfor:
    move $v0,$t1
returnfact:
    jr $ra


main:
addi $sp,$sp,-4
sw $ra,0($sp)

li $a1,3
jal fact
move $a0,$v0

li $v0,1
syscall
lw $ra,0($sp)
addi $sp,$sp,4
jr $ra