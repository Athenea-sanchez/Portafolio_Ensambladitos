; ==============================================================================
; @brief  Convierte un entero a texto usando un buffer local en la pila y lo
;         imprime en pantalla llamando a int_to_str y print_str.
;
; Registro de Activación:
;   [ebp + 8]  : Número entero a imprimir (num) (DWord / int)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 12] : Buffer local char[12] para la cadena convertida
;
; @param  [ebp + 8] : Entero a desplegar en pantalla (num)
; @return Imprime el número formateado en stdout.
; ==============================================================================
print_int:
    push ebp
    mov ebp, esp
    sub esp, 12         ; reservar buffer[12]
    mov eax, [ebp+8]
    lea edx, [ebp-12]
    push edx
    push eax
    call int_to_str
    add esp, 8
    lea edx, [ebp-12]
    push edx
    call print_str
    add esp, 4
    mov esp, ebp
    pop ebp
    ret
