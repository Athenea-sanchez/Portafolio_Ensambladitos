; ==============================================================================
; @brief  Calcula de forma iterativa el factorial de un número entero positivo
;         (n!) mediante multiplicaciones sucesivas.
;
; Registro de Activación:
;   [ebp + 12] : Número entero positivo de entrada (n) (DWord / int)
;   [ebp + 8]  : Espacio en pila para el valor de retorno (DWord / int)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Respaldo de ESI
;   [ebp - 8]  : Acumulador parcial del factorial (DWord / int)
;
; @param  [ebp + 12] : Número entero positivo (n)
; @return Guarda el factorial en [ebp + 8] y en EAX.
; ==============================================================================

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
