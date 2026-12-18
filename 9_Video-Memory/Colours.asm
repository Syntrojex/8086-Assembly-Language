[org 0x0100]

jmp start

message: db 'DISPLAY TEST'
colors:  db 01h, 02h, 03h, 04h, 05h, 06h
         db 09h, 0Ah, 0Bh, 0Ch, 0Dh, 0Eh

start:
    mov ax, 0B800h
    mov es, ax
    cld
    mov ax, 0E40h          ; Yellow '@'
    mov di, 12 * 160       ; Row 12 offset
    mov cx, 80
    rep stosw
    mov di, 2 * 160        ; Starting at row 2, column 0
    mov si, message
    mov bx, colors
    mov cx, 12

diagonal_loop:
    mov al, [si]
    mov ah, [bx]
    mov [es:di], ax

    inc si
    inc bx

    add di, 162

    loop diagonal_loop

    mov ax, 0x4C00
    int 0x21