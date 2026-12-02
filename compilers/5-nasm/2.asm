global main
extern write_signed

section .data
    A  dd  12
    B  dd  30

section .bss
    S  resd  1

section .text
main:
    mov eax, [A]
    add eax, [B]
    mov [S], eax

    push dword [S]
    call write_signed
    add esp, 4

    ret
