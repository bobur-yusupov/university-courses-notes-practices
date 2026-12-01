global main
extern write_signed

section .text
main:
    mov eax, 8
    mov ebx, 5

    add eax, ebx
    sub eax, 3

    push eax
    call write_signed
    add esp, 4

    mov eax, 0
    ret
