factorial:
    push ebp
    mov ebp, esp
    mov ecx, [ebp + 8]      ; n
    cmp ecx, 0
    je .cas_bas
    cmp ecx, 1
    je .cas_bas
    mov eax, 1              ; acumulador

.while:
    cmp ecx, 1
    jle .epilogo
    mul ecx                 ; eax = eax * ecx
    dec ecx
    jmp .while

.cas_bas:
    mov eax, 1

.epilogo:
    mov esp, ebp
    pop ebp
    ret
