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


    jal fib_iter
    move $t0, $v0      


    li $v0, 4
    la $a0, result_msg
    syscall

  
    li $v0, 1
    move $a0, $t0
    syscall


    li $v0, 10
    syscall




fib_iter:

    beq $a0, $zero, fib_zero      
    beq $a0, 1, fib_one         

 
    li $t1, 0    
    li $t2, 1    
    li $t3, 2     

fib_loop:
    bgt $t3, $a0, fib_done  

    add $t4, $t1, $t2        
    move $t1, $t2            
    move $t2, $t4            

    addi $t3, $t3, 1      
    j fib_loop

fib_done:
    move $v0, $t2           
    jr $ra

fib_zero:
    li $v0, 0
    jr $ra

fib_one:
    li $v0, 1
    jr $ra
