; ==============================================================================
; @brief  Evalúa si un número entero positivo es primo probando divisores desde
;         2 hasta n/2 (o n-1) y devuelve un valor booleano (1 = true, 0 = false).
;
; Registro de Activación:
;   [ebp + 12] : Número entero positivo a evaluar (n) (DWord / int)
;   [ebp + 8]  : Espacio reservado para el valor de retorno booleano (DWord)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Respaldo de registro ESI
;   [ebp - 8]  : Variable local temporal t1 (resultado booleano) (DWord)
;
; @param  [ebp + 12] : Número entero positivo (n)
; @return Escribe 1 (primo) o 0 (no primo) en [ebp + 8] y en EAX.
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
