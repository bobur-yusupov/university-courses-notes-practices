global main
extern read_unsigned, write_unsigned
extern read_boolean, write_boolean
segment .bss

segment .text
main:
xor eax, eax
mov eax, 5
push eax
mov eax, 1
push eax
mov eax, 5
pop ecx
mov ebx, eax
mov eax, 1
label0:
cmp ecx, 0
je near label1
mul ebx
dec ecx
jmp label0
label1:
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
xor eax, eax
mov eax, 25
push eax
mov eax, 2
push eax
mov eax, 5
pop ecx
mov ebx, eax
mov eax, 1
label2:
cmp ecx, 0
je near label3
mul ebx
dec ecx
jmp label2
label3:
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
xor eax, eax
mov eax, 125
push eax
mov eax, 3
push eax
mov eax, 5
pop ecx
mov ebx, eax
mov eax, 1
label4:
cmp ecx, 0
je near label5
mul ebx
dec ecx
jmp label4
label5:
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
xor eax, eax
mov eax, 256
push eax
mov eax, 8
push eax
mov eax, 2
pop ecx
mov ebx, eax
mov eax, 1
label6:
cmp ecx, 0
je near label7
mul ebx
dec ecx
jmp label6
label7:
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
xor eax, eax
mov eax, 256
push eax
mov eax, 3
push eax
mov eax, 2
pop ecx
mov ebx, eax
mov eax, 1
label8:
cmp ecx, 0
je near label9
mul ebx
dec ecx
jmp label8
label9:
push eax
mov eax, 2
pop ecx
mov ebx, eax
mov eax, 1
label10:
cmp ecx, 0
je near label11
mul ebx
dec ecx
jmp label10
label11:
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4

ret
