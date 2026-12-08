==============================================================================
; @brief  Recorre un arreglo de enteros, verifica cuáles elementos son primos
;         llamando a es_primo y almacena los primos encontrados en 'resultados'.
;
; Registro de Activación:
;   [ebp + 16] : Puntero/referencia a arreglo de resultados (según diagrama p.77)
;   [ebp + 12] : Longitud del arreglo de entrada (n) (DWord / int)
;   [ebp + 8]  : Dirección base del arreglo de entrada (DWord / int*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   (Usa ESI = contador de primos, ECX = índice i, EBX = base del arreglo)
;
; @param  [ebp + 8]  : Arreglo de enteros
; @param  [ebp + 12] : Longitud del arreglo
; @return Llena el arreglo global 'resultados' con los números primos hallados.
; ==============================================================================

section .bss
    resultados resd 1000

section .text
    global arreglos_p
    extern es_primo

arreglos_p:
    push ebp
    mov ebp, esp
    push esi
    push edi
    push ebx
    xor esi, esi            ; contador de primos
    xor ecx, ecx            ; índice i = 0

.while:
    cmp ecx, [ebp + 12]     ; i < len
    jge .end
    mov ebx, [ebp + 8]      ; &arr
    mov edx, [ebx + ecx * 4]
    push ecx
    sub esp, 4              ; espacio para retorno
    push edx                ; arr[i]
    call es_primo
    add esp, 4
    pop eax                 ; resultado booleano
    pop ecx
    cmp eax, 1
    jne .sig_iteracion
    mov edi, resultados
    mov ebx, [ebp + 8]
    mov edx, [ebx + ecx * 4]
    mov [edi + esi * 4], edx
    inc esi

.sig_iteracion:
    inc ecx
    jmp .while

.end:
    pop ebx
    pop edi
    pop esi
    mov esp, ebp
    pop ebp
    ret
