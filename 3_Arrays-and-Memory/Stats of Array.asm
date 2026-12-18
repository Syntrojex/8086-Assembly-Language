[org 0x0100]

jmp start

array1: dw 6, 7, 3, 9, 100, 5, 1, 50
lenArray1: dw 8

statsOfArray:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push si

    push word [bp+6]
    push word [bp+4]
    call BubbleSort
    add sp, 4

    mov bx, [bp+6]
    mov cx, [bp+4]

    mov ax, [bx]
    mov [bp+8], ax

    mov si, cx
    dec si
    shl si, 1
    mov ax, [bx+si]
    mov [bp+10], ax

    mov si, cx
    shr si, 1
    shl si, 1
    mov ax, [bx+si]
    mov [bp+12], ax

    pop si
    pop cx
    pop bx
    pop ax
    pop bp
    ret


BubbleSort:
    push bp
    mov bp, sp
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov bx, [bp+6]
    mov cx, [bp+4]
    dec cx
    jz sortDone

outerLoop:
    xor si, si
    mov di, cx

innerLoop:
    mov ax, [bx+si]
    mov dx, [bx+si+2]

    cmp ax, dx
    jbe noSwap

    mov [bx+si], dx
    mov [bx+si+2], ax

noSwap:
    add si, 2
    dec di
    jnz innerLoop

    loop outerLoop

sortDone:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    ret


start:
    sub sp, 6
    push word array1
    push word [lenArray1]
    call statsOfArray
    add sp, 4

    pop ax                  ; min
    pop bx                  ; max
    pop cx                  ; median

    mov ax, 0x4C00
    int 0x21