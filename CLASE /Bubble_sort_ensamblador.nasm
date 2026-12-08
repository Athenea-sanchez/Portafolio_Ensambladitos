; ==============================================================================
; @brief  Ordena de forma ascendente un arreglo de enteros de 32 bits mediante
;         el algoritmo de ordenamiento burbuja (Bubble Sort).
;
; Registro de Activación:
;   [ebp + 12] : Cantidad de elementos del arreglo (n) (DWord / int)
;   [ebp + 8]  : Dirección base del arreglo (a) (DWord / int*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   (Usa ESI = índice externo i, EDI = índice interno j, EBX = &a)
;
; @param  [ebp + 8]  : Puntero al arreglo (a)
; @param  [ebp + 12] : Tamaño del arreglo (n)
; @return Ordena el arreglo directamente en memoria (void).
; ==============================================================================

bubble_sort:
    push ebp
    mov ebp, esp
    push edi
    push esi
    push ebx

    xor esi, esi            ; i = 0
    mov edx, [ebp + 12]     ; n
    mov ebx, [ebp + 8]      ; &a
    dec edx                 ; n - 1

w1:
    cmp esi, edx
    jge end_w1
    xor edi, edi            ; j = 0
    mov ecx, edx
    sub ecx, esi            ; n - 1 - i

w2:
    cmp edi, ecx
    jge end_w2
    mov eax, 4
    mul edi                 ; eax = j * 4
    mov edx, [ebx + eax]    ; a[j]
    cmp edx, [ebx + eax + 4]
    jle end_cmp
    push ecx
    mov ecx, [ebx + eax + 4]
    mov [ebx + eax], ecx
    mov [ebx + eax + 4], edx
    pop ecx

end_cmp:
    inc edi
    jmp w2

end_w2:
    inc esi
    mov edx, [ebp + 12]
    dec edx
    jmp w1

end_w1:
    pop ebx
    pop esi
    pop edi
    mov esp, ebp
    pop ebp
    ret
