[org 0x0100]

jmp start

string: db 'STRING LAB'
buffer: times 20 db 0

start:
    push cs
    pop ds

    ; Prepare buffer: character + attribute (0Bh)
    mov si, string
    mov di, buffer
    mov cx, 10

prepare_buffer:
    lodsb
    stosb
    mov al, 0Bh
    stosb
    loop prepare_buffer

    ; Calculate row offset = 4 * 160
    mov ax, 4
    mov bx, 160
    mul bx
    mov di, ax

    ; Calculate column offset = 25 * 2
    mov ax, 25
    mov bx, 2
    mul bx
    add di, ax

    ; Set ES to video memory
    mov ax, 0B800h
    mov es, ax

    ; Copy buffer to video memory
    mov si, buffer
    mov cx, 20
    cld
    rep movsb

    ; Terminate program
    mov ax, 0x4C00
    int 0x21