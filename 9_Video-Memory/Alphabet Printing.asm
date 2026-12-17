[org 0x0100]

jmp start

leftCol:   dw 0
rightCol:  dw 79
direction: dw 0

start:
    mov ax, 0B800h
    mov es, ax

    mov di, 0
    mov word [es:di], 0741h

    mov di, 158
    mov word [es:di], 0742h

mainLoop:
    call delay

    mov di, [leftCol]
    shl di, 1
    mov word [es:di], 0720h

    mov di, [rightCol]
    shl di, 1
    mov word [es:di], 0720h

    cmp word [direction], 0
    jne moveBack

moveCenter:
    inc word [leftCol]
    dec word [rightCol]

    cmp word [leftCol], 39
    jne drawChars

    mov word [direction], 1
    jmp drawChars

moveBack:
    dec word [leftCol]
    inc word [rightCol]

    cmp word [leftCol], 0
    jne drawChars

    mov word [direction], 0

drawChars:
    mov di, [leftCol]
    shl di, 1
    mov word [es:di], 0741h

    mov di, [rightCol]
    shl di, 1
    mov word [es:di], 0742h

    jmp mainLoop


delay:
    push cx
    push dx

    mov dx, 4

outerLoop:
    mov cx, 0FFFFh

innerLoop:
    loop innerLoop

    dec dx
    jnz outerLoop

    pop dx
    pop cx
    ret