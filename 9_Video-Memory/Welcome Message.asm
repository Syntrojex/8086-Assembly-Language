[org 0x0100]

jmp start

message: db 'WELCOME TO COAL LAB'
msg_len equ 19

; --------------------------------
; Delay Procedure
; --------------------------------
Delay:
    push cx
    push dx

    mov dx, 25
delay_outer:
    mov cx, 0FFFFh
delay_inner:
    loop delay_inner
    dec dx
    jnz delay_outer

    pop dx
    pop cx
    ret

; --------------------------------
; Main Program
; --------------------------------
start:
    push cs
    pop ds

    mov ax, 0B800h
    mov es, ax

    cld

    mov bp, 0              ; Starting column

scroll_loop:
    ; Clear row 10
    mov ax, 10
    mov bx, 160
    mul bx
    mov di, ax

    mov cx, 80
    mov ax, 0720h          ; Blank with normal attribute
    rep stosw

    ; Calculate position: row 10, current column
    mov ax, 10
    mov bx, 160
    mul bx
    mov di, ax

    mov ax, bp
    shl ax, 1
    add di, ax

    ; Display message using MOVSB
    mov si, message
    mov cx, msg_len

print_message:
    lodsb
    stosb
    mov al, 0Bh            ; Light cyan attribute
    stosb
    loop print_message

    call Delay

    inc bp
    cmp bp, 61
    jbe scroll_loop

    ; Exit to DOS
    mov ax, 0x4C00
    int 0x21