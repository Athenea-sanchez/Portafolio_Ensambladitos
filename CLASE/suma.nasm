; ==============================================================================
; @brief  Programa que lee dos dígitos ASCII desde el teclado, valida que estén 
;         entre '0' y '9', los convierte a enteros, realiza la suma e imprime 
;         el resultado en pantalla (manejando decenas y unidades).
;
; Registro de Activación:
;   [ebp + 4] : Dirección de retorno
;   [ebp + 0] : ebp anterior
; @param  [ebp - 2] : Primer dígito ingresado desde el teclado (Byte / ASCII)
; @param  [ebp - 4] : Segundo dígito ingresado desde el teclado (Byte / ASCII)
; @param  [ebp - 5] : Dígito de las unidades para la salida (Byte / ASCII)
; @param  [ebp - 6] : Dígito de las decenas para la salida (Byte / ASCII '1')
;
; @return Imprime el número resultante de la suma en pantalla y termina mediante sys_exit.
; ==============================================================================

global _start

section .text
_start:
    ; --- Prolongo  ---
    ; Establece el puntero base y reserva espacio de memoria en la pila
    ; para las 4 variables locales (hasta [ebp-6]).
    
    push ebp                
    mov ebp, esp            
    sub esp, 6              

    ;-----Lectura primer digito.-----
    ; Realiza la llamada a sys_read para capturar un byte de la entrada estandar (teclado) 
    ; ocupa edx, 1 para solamente leer un byte
    ; guarda lo que lee en la dirección de memoria [ebp-2]


Sys_read1:
    mov eax, 3             
    mov ebx, 0              
    lea ecx, [ebp-2]       
    mov edx, 1              
    int 0x80     

; --- validacion primer digito ----
; Carga el primer byte leído desde el teclado ([ebp-2]) en el registro EAX
; aplicamos movzx para limpiar los 24 bits superiores y 
; evitar residuos de memoria
; se valida si su valor en código ASCII se encuentra dentro del rango ['0', '9']
; Si el byte es menor que '0' (jl) o mayor que '9' (jg), se considera una entrada 
; inválida y salta a la etiqueta Sys_read1 para reintentar la lectura

Comparación_1:
    movzx eax, byte [ebp-2]       
    cmp eax, '0'             
    jl Sys_read1           
    cmp eax, '9'            
    jg Sys_read1    

;--- Lectura segundo digito ----
; Realiza la llamada a sys_read para capturar un byte de la entrada estandar (teclado) 
; ocupa edx, 1 para solamente leer un byte
; guarda lo que lee en la dirección de memoria [ebp-4]

Sys_read2:
    mov eax, 3              
    mov ebx, 0              
    lea ecx, [ebp-4]       
    mov edx, 1              
    int 0x80               

;--- Validacion del segundo digito ----
;  Carga el primer byte leído desde el teclado ([ebp-4]) en el registro EAX
; aplicamos movzx para limpiar los 24 bits superiores y 
; evitar residuos de memoria
; se valida si su valor en código ASCII se encuentra dentro del rango ['0', '9']
; Si el byte es menor que '0' (jl) o mayor que '9' (jg), se considera una entrada 
; inválida y salta a la etiqueta Sys_read2 para reintentar la lectura

Comparación_2:
    movzx eax, byte [ebp-4]  
    cmp eax, '0'            
    jl Sys_read2           
    cmp eax, '9'            
    jg Sys_read2            

;---Ascii a num ---
;Carga cada uno de los bytes leídos desde la pila en registros de 32 bits, 
; utilizando movzx para limpiar los 24 bits superiores y evitar residuos
; le resta la constante ASCII '0' (48 decimal) a cada registro

transformar:
    movzx eax, byte [ebp-2] 
    sub eax, '0'            
    movzx ebx, byte [ebp-4] 
    sub ebx, '0'           

;----- operacion---
; Suma los valores enteros en EAX y EBX (a + b) evalua si el resultado 
; es menor o igual a 9 si es asi salta para imprimir un único dígito
; Si supera 9, le resta 10 para aislar el valor numérico de las unidades ya que 
; el dígito de las decenas siempre será 1, lo convierte a código ASCII sumándole '0' 
; y guarda el byte bajo (AL) en [ebp-5] sin alterar el resto de la pila

Operación:
    add eax, ebx            
    cmp eax, 9            
    jle un_dígito          
    sub eax, 10             
    add eax, '0'            
    mov [ebp-5], al         

   ; --- decenas y unidades ----
   ; cuando la suma es mayor a 9, guarda el 1 de las decenas en [ebp-6]
   ;  hace el sys write del 1 en la salida estandar (pantalla) de un byte
   ; Imprime las unidades con [ebp-5], sale con un jmp para evitar que se cicle 

.decenas:
    mov byte [ebp-6], '1'  

    mov eax, 4             
    mov ebx, 1              
    lea ecx, [ebp-6]        
    mov edx, 1              
    int 0x80                

    mov eax, 4              
    mov ebx, 1               
    lea ecx, [ebp-5]       
    mov edx, 1              
    int 0x80               

    jmp salir              

; -- imprime un solo digito ---
;convierte a ascii el resultado, impime un solo digito sin decenas
;guarda en el byte inferior (AL) en [ebp-5] para evitar sobreescribir la pila

un_dígito:
    add eax, '0'           
    mov [ebp-5], al          

  
    mov eax, 4              
    mov ebx, 1             
    lea ecx, [ebp-5]       
    mov edx, 1             
    int 0x80               

    ; --- Epilogo y salida del sistema ---
    ; sys_ exit con ret 0
    
    salir:
    mov eax, 1             
    xor ebx, ebx          
   
    mov esp, ebp           
    pop ebp                 
    int 0x80
