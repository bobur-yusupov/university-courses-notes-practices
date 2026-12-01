global main
extern write_unsigned

section .text
main:
    mov ebx, 42
    mov eax, ebx

    push eax
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret
