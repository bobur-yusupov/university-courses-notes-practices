global main
extern write_signed

section .text
main:
    mov eax, 10
    mov ebx, 25

    sub eax, ebx

    push eax
    call write_signed
    add esp, 4

    mov eax, 0
    ret
