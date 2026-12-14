global main
extern read_unsigned, write_unsigned
extern read_boolean, write_boolean
segment .bss
label0: resd 1
label1: resd 1

segment .text
main:
mov eax, 5
push eax
mov eax, 4
pop ebx
cmp eax, ebx
jbe label3
mov eax, ebx

label3: 
push eax
mov eax, 3
pop ebx
cmp eax, ebx
jbe label5
mov eax, ebx

label5: 
push eax
mov eax, 2
pop ebx
cmp eax, ebx
jbe label7
mov eax, ebx

label7: 
push eax
mov eax, 1
pop ebx
cmp eax, ebx
jbe label9
mov eax, ebx

label9: 
push eax
mov eax, 4
push eax
mov eax, 3
pop ebx
cmp eax, ebx
jbe label11
mov eax, ebx

label11: 
push eax
mov eax, 2
pop ebx
cmp eax, ebx
jbe label13
mov eax, ebx

label13: 
push eax
mov eax, 1
pop ebx
cmp eax, ebx
jbe label15
mov eax, ebx

label15: 
push eax
mov eax, 5
pop ebx
cmp eax, ebx
jbe label17
mov eax, ebx

label17: 
pop ebx
cmp eax, ebx
jbe label19
mov eax, ebx

label19: 
push eax
mov eax, 3
push eax
mov eax, 2
pop ebx
cmp eax, ebx
jbe label21
mov eax, ebx

label21: 
push eax
mov eax, 1
pop ebx
cmp eax, ebx
jbe label23
mov eax, ebx

label23: 
push eax
mov eax, 5
pop ebx
cmp eax, ebx
jbe label25
mov eax, ebx

label25: 
push eax
mov eax, 4
pop ebx
cmp eax, ebx
jbe label27
mov eax, ebx

label27: 
pop ebx
cmp eax, ebx
jbe label29
mov eax, ebx

label29: 
push eax
mov eax, 2
push eax
mov eax, 1
pop ebx
cmp eax, ebx
jbe label31
mov eax, ebx

label31: 
push eax
mov eax, 5
pop ebx
cmp eax, ebx
jbe label33
mov eax, ebx

label33: 
push eax
mov eax, 4
pop ebx
cmp eax, ebx
jbe label35
mov eax, ebx

label35: 
push eax
mov eax, 3
pop ebx
cmp eax, ebx
jbe label37
mov eax, ebx

label37: 
pop ebx
cmp eax, ebx
jbe label39
mov eax, ebx

label39: 
push eax
mov eax, 1
push eax
mov eax, 5
pop ebx
cmp eax, ebx
jbe label41
mov eax, ebx

label41: 
push eax
mov eax, 4
pop ebx
cmp eax, ebx
jbe label43
mov eax, ebx

label43: 
push eax
mov eax, 3
pop ebx
cmp eax, ebx
jbe label45
mov eax, ebx

label45: 
push eax
mov eax, 2
pop ebx
cmp eax, ebx
jbe label47
mov eax, ebx

label47: 
pop ebx
cmp eax, ebx
jbe label49
mov eax, ebx

label49: 
mov [label0], eax
xor eax, eax
mov eax, 1
push eax
mov eax, [label0]
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4
mov eax, 21
mov [label0], eax
mov eax, [label0]
push eax
mov eax, [label0]
push eax
mov eax, 2
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label51
mov eax, ebx

label51: 
push eax
mov eax, [label0]
push eax
mov eax, 3
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label53
mov eax, ebx

label53: 
push eax
mov eax, [label0]
push eax
mov eax, 4
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label55
mov eax, ebx

label55: 
push eax
mov eax, [label0]
push eax
mov eax, 5
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label57
mov eax, ebx

label57: 
push eax
mov eax, [label0]
push eax
mov eax, 6
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label59
mov eax, ebx

label59: 
push eax
mov eax, [label0]
push eax
mov eax, 7
pop ebx
mul ebx
pop ebx
cmp eax, ebx
jbe label61
mov eax, ebx

label61: 
mov [label1], eax
xor eax, eax
mov eax, [label0]
push eax
mov eax, [label1]
pop ebx
cmp eax, ebx
sete al
push eax
call write_boolean
add esp,4

ret
