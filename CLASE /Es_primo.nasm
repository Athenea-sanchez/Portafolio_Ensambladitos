; ==============================================================================
; @brief  Determina si un entero n es primo probando divisores desde i = 2
;         hasta n / 2 y escribe el resultado booleano (1 = primo, 0 = no primo)
;         en la dirección de retorno/resultado pasada en la pila.
;
; Registro de Activación:
;   [ebp + 12] : Entero a evaluar n (DWord / int)
;   [ebp + 8]  : Dirección donde se almacena el resultado (1 o 0, DWord)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : ESI guardado (push esi) / espacio local reservado (sub esp, 4)
;   (Usa ESI como divisor i, EAX como dividendo/cociente, EBX = 2 y EDX = resto)
;
; @param  [ebp + 12] : Entero n a verificar si es primo
; @param  [ebp + 8]  : Puntero/espacio en pila para guardar el resultado (0 o 1)
; @return Escribe 1 (verdadero) o 0 (falso) en dword [ebp + 8]
; ==============================================================================

es_primo:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4
    cmp dword [ebp + 12], 1
    jg .L1
    mov dword [ebp + 8], 0
    jmp .end

.L1:
    mov esi, 2              ; i = 2
.while:
    mov eax, [ebp + 12]     ; eax = n
    mov ebx, 2
    xor edx, edx
    div ebx                 ; eax = n / 2
    cmp esi, eax
    jg .true
    mov eax, [ebp + 12]
    xor edx, edx
    div esi                 ; edx = n % i
    cmp edx, 0
    je .falso
    inc esi
    jmp .while

.falso:
    mov dword [ebp + 8], 0
    jmp .end

.true:
    mov dword [ebp + 8], 1

.end:
    pop esi
    mov esp, ebp
    pop ebp
    ret
