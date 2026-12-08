; ==============================================================================
; @brief  Recorre un arreglo de enteros de 32 bits e imprime cada elemento en
;         pantalla separado por un espacio o salto de línea.
;
; Registro de Activación:
;   [ebp + 12] : Tamaño del arreglo (tam) (DWord / int)
;   [ebp + 8]  : Dirección base del arreglo (a) (DWord / int*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   (Usa ESI como índice i y EBX como puntero base del arreglo)
;
; @param  [ebp + 8]  : Puntero al arreglo (a)
; @param  [ebp + 12] : Cantidad de elementos (tam)
; @return Imprime todos los elementos del arreglo en stdout.
; ==============================================================================

extern print_int
extern print_str

section .data
    str1 db ", ", 0
    ln db 10, 0

section .text
    global print_array

print_array:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    xor esi, esi            ; i = 0
    mov ebx, [ebp + 8]      ; &a

begin_print:
    cmp esi, [ebp + 12]     ; i < tam
    jge end_print
    mov eax, 4
    mul esi
    mov ecx, [ebp + 8]
    add ecx, eax
    push dword [ecx]
    call print_int
    add esp, 4
    push str1
    call print_str
    add esp, 4
    inc esi
    jmp begin_print

end_print:
    push ln
    call print_str
    add esp, 4
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
