; ==============================================================================
; @brief  Invierte el orden de los caracteres de una cadena terminada en '\0'
;         in-place utilizando dos índices (izquierdo y derecho).
;
; Registro de Activación:
;   [ebp + 8]  : Puntero a la cadena a invertir (str) (DWord / char*)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;   [ebp - 8]  : Longitud de la cadena (len) (DWord)
;   [ebp - 12] : Índice izquierdo (left) (DWord)
;   [ebp - 16] : Índice derecho (right) (DWord)
;   [ebp - 20] : Variable temporal para intercambio (tmp) (Byte/DWord)
;
; @param  [ebp + 8] : Dirección de la cadena (str)
; @return Modifica la cadena original dejándola invertida.
; ==============================================================================
str_rev:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 20
    push dword [ebp+8]  ; str
    call str_len
    mov [ebp-8], eax    ; len
    ; ... (ciclo de intercambio y epílogo)
