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
    li $t1 ,1
    li $t2,0
    addi $t3,$t0,1

for:
    add $t2,$t2,$t0
    li $v0,5
    syscall
    move $t0,$v0
    addi $t1,1

    j if
if:
    bne $t1,$t3,for
    j end
end:
    li $v0,4
    la $a0,result
    syscall
    move $a0,$t2
    li $v0,1
    syscall
    li $v0,10
    syscall

