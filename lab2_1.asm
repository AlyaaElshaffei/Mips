.data
num1:.asciiz "Enter the frist number\n"
num2 :.asciiz "Enter the second number\n"
result :.asciiz "Result = "


.text
    main:
        li $v0,4
        la $a0,num1
        syscall
        li $v0,5
        syscall
        move $t0,$v0

        li $v0,4
        la $a0,num2
        syscall

        li $v0,5
        syscall

        add $a0,$v0,$t0

        li $v0,4
        la $a0,result
        syscall
        
        add $a0,$v0,$t0

        li $v0,1
        syscall

        li $v0,10
        syscall