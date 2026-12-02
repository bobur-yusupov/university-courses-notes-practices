global main
extern read_unsigned
extern write_unsigned

section .text
main:
    call read_unsigned    ; eax = the number (e.g. 47)

    mov edx, 0      ; clear edx before div
    mov ecx, 10     ; divisor
    div ecx         ; eax = 4 (quotient), edx = 7 (remainder)

    mov ebx, edx    ; save remainder in ebx (survives calls)

    push eax        ; print quotient
    call write_unsigned
    add esp, 4

    push ebx         ; print remainder
    call write_unsigned
    add esp, 4

    mov eax, 0
    ret
