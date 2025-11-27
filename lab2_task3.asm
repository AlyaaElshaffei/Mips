.data
num:.asciiz "Enter a number\n"
pos:.asciiz "poitive\n"
nev:.asciiz "Negative\n"
zero:.asciiz "zerto\n"


.text
main:
    li $v0,4
    la $a0,num
    syscall
    
switch:
      li $v0,5
      syscall
      move $t0,$v0
      j case1
case1:
     bnez $t0 ,case2
     la $a0,zero
     j defult
 
case2:
     blt $t0 ,$0,case3
     la $a0,pos
     j defult

case3:
     la $a0,nev
    
defult:
    li $v0,4 
    syscall 

exit:

    li $v0,10
    syscall
