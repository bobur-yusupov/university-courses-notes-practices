section .data
A  dd  10
B  dd  3

section .text
main:
    mov eax, [A]   ; eax = 10
    add eax, [B]   ; eax <-- 10 + 3 = 13
    mov [B], eax   ; B = 13
    sub dword [A], 4    ; A = 6
    mov eax, [A]   ; eax = 6

; ---------------------------------------------
main:
    mov dword [X], [Y]
    mov eax, [X]
    inc dword [X]
    mov [X], ebx
    add dword [X], 5
