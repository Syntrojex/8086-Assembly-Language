[org 0x0100]
jmp start

string1:     db 'P@ssword'
string2:     db 'P@ssword'
length:      dw 8

msg_equal:   db 'Strings are equal.$'
msg_match:   db 'Strings are NOT equal.$'

start:
    mov ax, ds
    mov es, ax

    mov si, string1
    mov di, string2

    mov cx, [length]

    cld
    repe cmpsb

    jz strings_match

strings_not_match:
    mov dx, msg_match
    jmp display_msg

strings_match:
    mov dx, msg_equal

display_msg:
    mov ah, 0x09
    int 0x21

exit_program:
    mov ax, 0x4c00
    int 0x21
