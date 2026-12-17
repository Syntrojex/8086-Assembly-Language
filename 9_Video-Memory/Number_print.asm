[org 0x0100]

jmp start

number: dw 0
row:    dw 0

printNumber:
    push ax
    push bx
    push cx
    push dx
    push di
    push es

    mov [number], ax

    mov ax, 0B800h
    mov es, ax

    mov ax, [row]
    mov bx, 160
    mul bx
    mov di, ax

    mov ax, [number]
    mov bx, 10
    xor cx, cx

convertDigits:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne convertDigits

displayDigits:
    pop dx
    add dl, '0'
    mov dh, 07h
    mov [es:di], dx
    add di, 2
    loop displayDigits

    inc word [row]

    pop es
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret


printNumbers:
    push bp
    mov bp, sp
    push cx
    push si


    mov cx, [bp+4]
    mov si, cx
    shl si, 1
    add si, 4
    mov word [row], 0

printLoop:
    cmp cx, 0
    je printDone

    mov ax, [bp+si]
    call printNumber

    sub si, 2
    dec cx
    jmp printLoop

printDone:
    pop si
    pop cx
    pop bp
    ret


start:
    push word 134
    push word 189
    push word 156
    push word 3

    call printNumbers

    add sp, 8

    mov ax, 0x4C00
    int 0x21