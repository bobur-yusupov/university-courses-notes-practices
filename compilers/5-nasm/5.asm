global main
extern read_unsigned
extern write_unsigned

section .text
main:
    call read_unsigned    ; eax = input value

    mov edx, 0
    mov ecx, 60
    div ecx

    mov ebx, edx

    push eax
    call write_unsigned
    add esp, 4

    push ebx
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret
