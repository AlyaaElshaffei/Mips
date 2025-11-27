.data 
num: .asciiz "Enter a number\n"
result: .asciiz "result = "

.text 
main:
    li $v0,4
    la $a0,num
    syscall
    
    li $v0,5
    syscall
    move $t0,$v0
    li $t1 ,0

do:
    add $t1,$t0,$t1
    li $v0,4
    la $a0,num
    syscall
    li $v0,5
    syscall
    move $t0,$v0
    j while
while:
    bnez $t0,do
    j end
end:
    li $v0,4
    la $a0,result
    syscall
    move $a0,$t1
    li $v0,1
    syscall
    li $v0,10
    syscall

