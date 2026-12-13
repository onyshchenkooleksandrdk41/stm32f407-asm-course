.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
.balign 4
numbers:
    .word 10, 20, 30, 40, 50  
result:
    .space 3                  

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers  
    ldr r4, =result      

    ldr r1, [r0, #4]     
    ldr r2, [r0, #12]    
    ldr r3, [r0, #16]     
    strb r1, [r4]         
    strb r2, [r4, #1]  
    strb r3, [r4, #2]   

stop:
    nop
    b stop
.size main, .-main
