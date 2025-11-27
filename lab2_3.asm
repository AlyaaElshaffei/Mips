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

    li $v0,5
    syscall
    move $t0,$v0
if:
   bnez $t0 ,elsif
   la $a0,zero
   j end
 
elsif:
     blt $t0 ,$0,else
     la $a0,pos
     j end

else:
    la $a0,nev
    
end:
    li $v0,4 
    syscall 

exit:

    li $v0,10
    syscall
