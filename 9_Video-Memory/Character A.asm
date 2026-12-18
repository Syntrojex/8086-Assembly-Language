[org 0x0100]
jmp start

character: db 'A'
length: dw 1

clrscr: 
    push es
    push ax
    push di
    mov ax, 0xb800
    mov es, ax
    mov di, 0
nextloc: 
    mov word [es:di], 0x0720
    add di, 2
    cmp di, 4000
    jne nextloc
    pop di
    pop ax
    pop es
    ret

printscr: 
    push bp
    mov bp, sp
    push es
    push ax
    push cx
    push si
    push di
    
    mov ax, 0xb800
    mov es, ax

    mov al, 80
    mov cl, [bp+10]
    mul cl
    add ax, [bp+12]
    shl ax, 1
    mov di, ax
    
    mov si, [bp+6]
    mov cx, [bp+4]
    mov ah, [bp+8]
    
nextchar: 
    mov al, [si]
    mov [es:di], ax
    add di, 2
    add si, 1
    loop nextchar
    
    pop di
    pop si
    pop cx
    pop ax
    pop es
    pop bp
    ret 10

start: 
    call clrscr 
    
    mov ax, 0
    push ax
    mov ax, 0
    push ax
    
    mov ax, 0x17
    push ax
    
    mov ax, character
    push ax
    push word [length]
    call printscr
    

    mov ax, 0x4c00
    int 0x21
