Fibbonacci:
    push ebp
    mov ebp, esp

    mov eax, [ebp+12]
.IF_1:
    cmp eax, 0
    jnz .IF_2
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret

.IF_2:
    cmp eax, 1
    jne .recursivo
    mov eax, 1
    mov esp, ebp
    pop ebp
    ret

.recursivo:
    dec eax             ;; num - 1 = eax
    sub esp, 4          ;; reservamos memoria
    mov [esp], eax      ;; (colocamos num - 1 en la pila)
    call Fibbonacci
    add esp, 4          ;; pop / limpieza
    sub esp, 4
    mov [esp], eax      ;; guardamos resultado en la pila
    mov eax, [ebp+12]   ;; leer num desde [ebp+12]
    sub eax, 2          ; num - 2 = eax
    sub esp, 4
    mov [esp], eax
    call Fibbonacci
    add esp, 4

    mov ebx, [esp]      ;; recuperamos el resultado de F(n - 1)
    add esp, 4
    add eax, ebx        ;; eax = Fibbo(n - 2) + Fibbo(n - 1)
    mov esp, ebp
    pop ebp
    ret
