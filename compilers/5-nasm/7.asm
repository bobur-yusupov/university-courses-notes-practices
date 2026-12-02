global main
extern write_unsigned
extern read_unsigned

section .text
main:
    call read_unsigned    ; eax
    mov ebx, 2            ; ebx = 2
    mov edx, 0            ; freed edx

    div ebx

    cmp edx, 0
    je even
    jmp odd

even:
    mov ecx, 1
    push ecx
    call write_unsigned
    add esp, 4

    ret

odd:
    mov ecx, 0
    push ecx
    call write_unsigned
    add esp, 4

    ret
