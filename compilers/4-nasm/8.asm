global main
extern write_signed

section .text
main:
    mov eax, 7

    add eax, eax
    add eax, eax

    push eax
    call write_signed
    add esp, 4

    mov eax, 0
    ret
