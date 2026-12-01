global main
extern write_unsigned

section .text
main:
    mov eax, 1
    mov ebx, 2

    mov ecx, eax
    mov eax, ebx
    mov ebx, ecx

    push eax
    call write_unsigned
    add esp, 4

    mov eax, ebx
    
    push eax
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret
