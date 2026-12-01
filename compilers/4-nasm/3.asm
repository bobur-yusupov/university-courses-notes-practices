global main
extern write_unsigned

section .text
main:
    mov ebx, 7
    mov ecx, ebx
    mov eax, ecx
    
    push eax
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret