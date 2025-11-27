fact:
    addi $sp,$sp,-4
    sw $ra,0($sp)

    li $t0,1


    ble $a1,$t0,fact0or1

    addi $sp,$sp,-4
    sw $a1,0($sp)

    addi $a1,$a1,-1

    jal fact
    lw $a1,0($sp)
    addi $sp,$sp,4

    mul $v0,$v0,$a1
    j returnfact
  
fact0or1:
    li $v0,1
    
    j returnfact

returnfact:
    lw $ra,0($sp)
    addi $sp,$sp,4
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