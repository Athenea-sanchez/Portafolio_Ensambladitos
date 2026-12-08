; ==============================================================================
; @brief  Calcula recursivamente el n-ésimo término de la serie de Fibonacci:
;         F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2).
;
; Registro de Activación:
;   [ebp + 8]  : Índice n de la sucesión de Fibonacci (num) (DWord / int)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   (Usa la pila temporalmente entre llamadas para resguardar F(n-1))
;
; @param  [ebp + 8] : Entero no negativo (num)
; @return Retorna F(n) en el registro EAX.
; ==============================================================================

fibonacci:
    push ebp
    mov ebp, esp
    mov eax, [ebp + 8]      ; num
    cmp eax, 0
    jne .if2
    mov eax, 0
    mov esp, ebp
    pop ebp
    ret

.if2:
    cmp eax, 1
    jne .rec
    mov eax, 1
    mov esp, ebp
    pop ebp
    ret

.rec:
    mov eax, [ebp + 8]
    dec eax                 ; num - 1
    push eax
    call fibonacci
    add esp, 4
    push eax                ; guarda fib(n - 1)

    mov eax, [ebp + 8]
    sub eax, 2              ; num - 2
    push eax
    call fibonacci
    add esp, 4              ; eax = fib(n - 2)

    pop ebx                 ; ebx = fib(n - 1)
    add eax, ebx            ; eax = fib(n - 1) + fib(n - 2)
    mov esp, ebp
    pop ebp
    ret
