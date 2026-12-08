factorial:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4
    mov esi, [ebp + 12]     ; n
    cmp esi, 0
    je .end_uno
    cmp esi, 1
    je .end_uno
    mov dword [ebp - 8], 1  ; acumulador = 1

.while:
    cmp esi, 1
    jle .end_f
    mov eax, [ebp - 8]
    mul esi
    mov [ebp - 8], eax
    dec esi
    jmp .while

.end_uno:
    mov dword [ebp + 8], 1
    jmp .epilogo

.end_f:
    mov eax, [ebp - 8]
    mov [ebp + 8], eax

.epilogo:
    add esp, 4
    pop esi
    mov esp, ebp
    pop ebp
    ret
