[org 0x0100]
jmp start

PrintRectangle:
push bp
mov bp,sp
push ax
push bx
push cx
push dx
push si
push di
push es

mov ax,0xb800
mov es,ax               ; es -> video memory
cld

mov si,[bp+12]          ; si = current row = top

rowloop:
mov ax,80
mul si                  ; ax = row * 80
add ax,[bp+10]          ; + left
shl ax,1                ; * 2 bytes per cell
mov di,ax               ; di = offset of (row,left)

mov cx,[bp+6]
sub cx,[bp+10]
inc cx                  ; cx = right - left + 1 cells in this row

mov ah,[bp+4]           ; attribute
mov al,0x20             ; space character
rep stosw               ; write the whole row of the rectangle

inc si
cmp si,[bp+8]
jbe rowloop             ; repeat until row > bottom

pop es
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop bp
ret 10

start:
mov ax,3
int 0x10                ; set text mode 80x25 (clears the screen)

mov ax,2
push ax                 ; top
mov ax,10
push ax                 ; left
mov ax,20
push ax                 ; bottom
mov ax,60
push ax                 ; right
mov ax,0x40
push ax                 ; attribute: red background
call PrintRectangle

mov ah,0
int 0x16                ; wait for a key press

mov ax,0x4c00
int 0x21