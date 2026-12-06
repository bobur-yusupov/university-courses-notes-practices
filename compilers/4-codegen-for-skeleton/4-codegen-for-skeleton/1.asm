global main
extern write_unsigned

section .text
main:
    mov ebx, 1
    jmp start

start:
    cmp ebx, 5
    ja end
    push ebx
    call write_unsigned
    add esp, 4
    inc ebx
    jmp start
end:
