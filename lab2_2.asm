.data
num1:.asciiz "Enter the four number\n"
result :.asciiz "Result = "


.text
main:
        li $v0,4
        la $a0,num1
        syscall

        li $v0,5
        syscall
        move $t0,$v0

        li $v0,5
        syscall
        move $t1,$v0

        li $v0,5
        syscall
        move $t2,$v0

        li $v0,5
        syscall
        move $t3,$v0

        add $t0,$t0,$t1
        add $t0,$t0,$t2
        add $t0,$t0,$t3

        li $v0,4
        la $a0,result
        syscall

        addi $t4,4

        div $t0,$t4
        mflo $t0
        move $a0,$t0

        li $v0,1
        syscall
        li $v0,10
        syscall


        