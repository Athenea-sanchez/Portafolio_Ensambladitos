; ==============================================================================
; @brief  Calcula la longitud de una cadena terminada en '\0' y la imprime en
;         la salida estándar (stdout) mediante sys_write.
;
; Registro de Activación:
;   [ebp + 8]  : Dirección de la cadena a imprimir (str) (DWord / char*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 4]  : Longitud de la cadena retornada por str_len (len) (DWord)
;
; @param  [ebp + 8] : Puntero a la cadena (str)
; @return Imprime la cadena en pantalla (stdout).
; ==============================================================================
print_str:
    push ebp
    mov ebp, esp
    sub esp, 4
    push dword [ebp+8]
    call str_len
    mov [ebp-4], eax

    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, [ebp+8]    ; str
    mov edx, [ebp-4]    ; len
    int 0x80

    mov esp, ebp
    pop ebp
    ret
