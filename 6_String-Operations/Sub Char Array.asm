[org 0x0100]

jmp start

string: db 'FASTNUCEFASTNU'
substring: db 'NU'
Index: dw -1

found_msg: db 'FOUND'
notfound_msg: db 'NOT FOUND'

start:
    push cs
    pop ds

    mov word [Index], -1

    mov si, string
    mov cx, 13

search_loop:
    cmp cx, 2
    jb not_found

    push cx
    push si

    mov di, substring
    mov cx, 2
    cld
    repe cmpsb

    pop si
    pop cx

    je found

    inc si
    dec cx
    jmp search_loop

found:
    mov ax, si
    sub ax, string
    mov [Index], ax
    jmp display_found

not_found:
    mov si, notfound_msg
    mov cx, 9
    mov ah, 07h
    jmp display_result

display_found:
    mov si, found_msg
    mov cx, 5
    mov ah, 0Ah

display_result:
    ; Calculate row 6 offset: 6 * 160
    mov ax, 6
    mov bx, 160
    mul bx
    mov di, ax

    ; Calculate column 25 offset: 25 * 2
    mov ax, 25
    mov bx, 2
    mul bx
    add di, ax

    mov ax, 0B800h
    mov es, ax
    cld

print_loop:
    lodsb
    stosw
    loop print_loop

    mov ax, 0x4C00
    int 0x21