global main
extern write_signed

section .text
main:
    mov eax, 9
    mov ebx, 11

    sub eax, ebx     ; eax <-- eax - ebx
    sub eax, 3       ; eax <-- eax - 3

    push eax
    call write_signed
    add esp, 4

    mov eax, 0
    ret
