; ==============================================================================
; @brief  Convierte un número entero con signo a su representación en cadena de
;         caracteres ASCII terminada en '\0', apoyándose en str_rev.
;
; Registro de Activación:
;   [ebp + 12] : Dirección base de la cadena destino (str) (DWord / char*)
;   [ebp + 8]  : Número entero a convertir (num) (DWord / int)
;   [ebp + 4]  : Dirección de retorno
;   [ebp + 0]  : ebp anterior
;
; @param  [ebp + 8]  : Número entero (num)
; @param  [ebp + 12] : Puntero al buffer destino (str)
; @return Escribe la cadena resultante en el buffer apuntado por [ebp + 12].
; ==============================================================================
section .text
global int_to_str
extern str_rev

int_to_str:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    push edi

    mov eax, [ebp+8]    ; num
    mov edi, [ebp+12]   ; str
    ; ... (conversión dígito a dígito y llamada a str_rev)
