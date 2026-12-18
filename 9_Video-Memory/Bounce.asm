[org 0x0100]

jmp start

row:     dw 0
col:     dw 0
row_dir: dw 1
col_dir: dw 1
color:   db 0Bh

Delay:
    push cx
    push dx

    mov dx, 10

delay_outer:
    mov cx, 0FFFFh

delay_inner:
    loop delay_inner
    dec dx
    jnz delay_outer

    pop dx
    pop cx
    ret

start:
    mov ax, 0B800h
    mov es, ax
    cld

main_loop:
    mov ax, [row]
    mov bx, 160
    mul bx
    mov di, ax

    mov ax, [col]
    shl ax, 1
    add di, ax

    mov al, '@'
    mov ah, [color]
    mov [es:di], ax

    call Delay

    mov word [es:di], 0720h

    ; Update row
    mov ax, [row]
    add ax, [row_dir]
    mov [row], ax

    cmp word [row], 0
    jl hit_top

    cmp word [row], 24
    jg hit_bottom

    jmp update_column

hit_top:
    mov word [row], 0
    mov word [row_dir], 1
    jmp change_color

hit_bottom:
    mov word [row], 24
    mov word [row_dir], -1

change_color:
    mov al, [color]
    inc al
    and al, 0Fh
    jnz save_color
    mov al, 0Bh

save_color:
    mov [color], al

update_column:
    mov ax, [col]
    add ax, [col_dir]
    mov [col], ax

    cmp word [col], 0
    jl hit_left

    cmp word [col], 79
    jg hit_right

    jmp main_loop

hit_left:
    mov word [col], 0
    mov word [col_dir], 1
    jmp bounce_color

hit_right:
    mov word [col], 79
    mov word [col_dir], -1

bounce_color:
    mov al, [color]
    inc al
    and al, 0Fh
    jnz save_bounce_color
    mov al, 0Bh

save_bounce_color:
    mov [color], al
    jmp main_loop

exit:
    mov ax, 0x4C00
    int 0x21