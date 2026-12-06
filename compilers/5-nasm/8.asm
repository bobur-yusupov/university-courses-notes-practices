global main
extern write_unsigned

section .text
main:
    mov eax, 20
    push eax
    mov eax, 8
    push eax
    mov eax, 3
    push eax

    pop ebx
    pop eax
    sub eax, ebx
    mov ebx, eax
    pop eax
    sub eax, ebx

    push eax
    call write_unsigned
    add esp, 4

    ret
