[org 0x0100]

mov ax, [temperature]
cmp ax, 0
jl store

cmp ax, 24
jbe store2

cmp ax, 69
jbe store3

mov [hot], ax
jmp terminate

store:
mov [freezing], ax
jmp terminate

store2:
mov [cold], ax
jmp terminate

store3:
mov [moderate], ax
jmp terminate

terminate:
mov ax, 0x4c00  ;terminate the program
int 0x21

temperature: dw 15
freezing: dw 0
cold: dw 0
moderate: dw 0
hot: dw 0