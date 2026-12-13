.syntax unified
.cpu cortex-m4
.thumb
.global main


.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values      
    mov r1, #9         
    mov r3, #0         
    mov r4, #0         
    mov r5, #10
    rsb r5, r5, #0     
    mov r6, #13        

loop:
    ldrsb r2, [r0]   
    cmp r2, r5         
    bge check_high     
    mov r2, r5     
    add r4, r4, #1   
    b store

check_high:
    cmp r2, r6       
    ble store           
    mov r2, r6           
    add r4, r4, #1       

store:
    strb r2, [r0]         
    add r3, r3, r2      
    add r0, r0, #1       
    subs r1, r1, #1   
    bne loop          

    lsl r7, r4, #2       
    add r3, r3, r7   

stop:
    nop
    b stop
.size main, .-main
