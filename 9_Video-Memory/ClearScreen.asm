[org 0x0100]

clrscr:
push es
push ax
push cx
push di


mov ax, 0xb800
mov es, ax
xor di, di

mov ax, 0xA
mov cx, 2000

cld
rep stosb

pop di
pop cx
pop ax
pop es
ret

mov ax, 0x4c00
int 0x21