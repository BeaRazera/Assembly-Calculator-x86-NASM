section .data
msg             db 10,"CALCULADORA ASSEMBLY",10
lmsg            equ $ - msg

msg1            db 10,"Digite o primeiro valor (ou a Base): ",0
lmsg1           equ $ - msg1

msg2            db 10,"Digite o segundo valor (ou o Expoente): ",0
lmsg2           equ $ - msg2

msgop           db 10,"(1 - Somar, 2 - Subtrair, 3 - Multiplicar, 4 - Dividir, 5 - Potenciar)",10,"Opcao: ",0
lmsgop          equ $ - msgop

msgresult       db 10,"Resultado: "
lmsgresult      equ $ - msgresult

msg_usar_ant    db 10,"Deseja usar o resultado anterior como valor 1 (ou Base)? (s/n): ",0
l_usar_ant      equ $ - msg_usar_ant

msgnovo         db 10,10,"Deseja fazer outra operacao? (s/n): ",10,0
lmsgnovo        equ $ - msgnovo

nlinha          db 10
lnlinha         equ $ - nlinha

msgerro         db 10,"Comando invalido!",10
lmsgerro        equ $ - msgerro


section .bss
valor1          resd 1
valor2          resd 1

sinal1          resb 1
sinal2          resb 1
sinalr          resb 1

ultimo_resultado resd 1
ultimo_sinal     resb 1
tem_resultado    resb 1 

op              resb 2
opcao_sair      resb 4
result          resb 15

section .text
global _start
_start:

; ---------------------------------------------------------------------
; mensagem inicial
; ---------------------------------------------------------------------
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, lmsg
    int 0x80

    ; Inicializa indicador de resultado anterior como falso (0)
    mov byte [tem_resultado], 0

; =====================================================================
; início do laço principal
; =====================================================================
loop_principal:

; ---------------------------------------------------------------------
; verifica se há resultado anterior para utilizar
; ---------------------------------------------------------------------
    mov al, byte [tem_resultado]
    cmp al, 1
    jne ler_base_manual

    ; Pergunta se quer usar o resultado anterior
    mov eax, 4
    mov ebx, 1
    mov ecx, msg_usar_ant
    mov edx, l_usar_ant
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, opcao_sair
    mov edx, 4
    int 0x80

    mov al, byte [opcao_sair]
    cmp al, 's'
    je usar_resultado_anterior
    cmp al, 'S'
    je usar_resultado_anterior
    jmp ler_base_manual

usar_resultado_anterior:
    mov eax, [ultimo_resultado]
    mov [valor1], eax
    mov al, byte [ultimo_sinal]
    mov byte [sinal1], al
    jmp v2 ; 

; ---------------------------------------------------------------------
; leitura do valor 1
; ---------------------------------------------------------------------
ler_base_manual:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg1
    mov edx, lmsg1
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, valor1
    mov edx, 8
    int 0x80

    mov esi, valor1
    mov byte [sinal1], '+'
    cmp byte [esi], '-'
    jne .p1_pos
    mov byte [sinal1], '-'
    inc esi
.p1_pos:
    xor eax, eax
.l_p1:
    mov cl, byte [esi]
    cmp cl, '0'
    jl .f_p1
    cmp cl, '9'
    jg .f_p1
    sub cl, '0'
    movzx ecx, cl
    imul eax, eax, 10
    add eax, ecx
    inc esi
    jmp .l_p1
.f_p1:
    mov [valor1], eax

; ---------------------------------------------------------------------
; leitura do valor 2
; ---------------------------------------------------------------------
v2:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg2
    mov edx, lmsg2
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, valor2
    mov edx, 8
    int 0x80

    mov esi, valor2
    mov byte [sinal2], '+'
    cmp byte [esi], '-'
    jne .p2_pos
    mov byte [sinal2], '-'
    inc esi
.p2_pos:
    xor eax, eax
.l_p2:
    mov cl, byte [esi]
    cmp cl, '0'
    jl .f_p2
    cmp cl, '9'
    jg .f_p2
    sub cl, '0'
    movzx ecx, cl
    imul eax, eax, 10
    add eax, ecx
    inc esi
    jmp .l_p2
.f_p2:
    mov [valor2], eax

; ---------------------------------------------------------------------
; menu
; ---------------------------------------------------------------------
    mov eax, 4
    mov ebx, 1
    mov ecx, msgop
    mov edx, lmsgop
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, op
    mov edx, 2
    int 0x80

    movzx eax, byte [op]
    sub al, '0'
	
; ---------------------------------------------------------------------
; desvio condicional
; ---------------------------------------------------------------------
    cmp al, 1
    je somar
    cmp al, 2
    je subtrair
    cmp al, 3
    je multiplicar
    cmp al, 4
    je dividir
    cmp al, 5
    je potenciar
    jmp erro

; ---------------------------------------------------------------------
; soma
; ---------------------------------------------------------------------
somar:
    mov al, byte [sinal1]
    mov bl, byte [sinal2]
    cmp al, bl
    jne sub_op
    mov dl, byte [sinal1]
    mov byte [sinalr], dl

    mov eax, [valor1]
    mov ebx, [valor2]
    add eax, ebx
    jmp organizar

sub_op:
    mov eax, [valor1]
    mov ebx, [valor2]
    cmp eax, ebx
    jg sinaldoprimeiro

    mov dl, byte [sinal2]
    mov byte [sinalr], dl
    mov eax, [valor2]
    mov ebx, [valor1]
    sub eax, ebx
    jmp organizar

sinaldoprimeiro:
    mov dl, byte [sinal1]
    mov byte [sinalr], dl
    sub eax, ebx
    jmp organizar

; ---------------------------------------------------------------------
; subtração
; ---------------------------------------------------------------------
subtrair:
    mov bl, byte [sinal2]
    cmp bl, '-'
    je trocasinalesoma
    mov byte [sinal2], '-'
    jmp somar
trocasinalesoma:
    mov byte [sinal2], '+'
    jmp somar
	
; ---------------------------------------------------------------------
; multiplicação
; ---------------------------------------------------------------------
multiplicar:
    mov cl, byte [sinal1]
    mov dl, byte [sinal2]
    cmp cl, dl
    je sinalpos_m
    mov byte [sinalr], '-'
    jmp continua_m
sinalpos_m:
    mov byte [sinalr], '+'
continua_m:
    mov eax, [valor1]
    mov ebx, [valor2]
    imul eax, ebx
    jmp organizar

; ---------------------------------------------------------------------
; divisão
; ---------------------------------------------------------------------
dividir:
    mov cl, byte [sinal1]
    mov dl, byte [sinal2]
    cmp cl, dl
    je sinalpos_d
    mov byte [sinalr], '-'
    jmp continua_d
sinalpos_d:
    mov byte [sinalr], '+'
continua_d:
    xor edx, edx
    mov eax, [valor1]
    mov ebx, [valor2]
    div ebx 
    jmp organizar

; ---------------------------------------------------------------------
; potenciação
; ---------------------------------------------------------------------
potenciar:
    mov al, byte [sinal1]
    mov byte [sinalr], '+'
    cmp al, '-'
    jne .faz_potencia

    mov eax, [valor2]
    test eax, 1
    jz .faz_potencia
    mov byte [sinalr], '-'

.faz_potencia:
    mov ecx, [valor2]
    mov eax, 1
    mov ebx, [valor1]

    cmp ecx, 0
    je organizar

.loop_pot:
    imul eax, ebx
    dec ecx
    jnz .loop_pot

    jmp organizar

; ---------------------------------------------------------------------
; bloco organizar (conversão, armazenamento e limpeza de zeros)
; ---------------------------------------------------------------------
organizar:
    mov [ultimo_resultado], eax
    mov dl, byte [sinalr]
    mov byte [ultimo_sinal], dl
    mov byte [tem_resultado], 1

    mov edi, result + 14
    mov byte [edi], 0
    dec edi

    mov ecx, eax
    cmp ecx, 0
    jne .convert_loop

    mov byte [edi], '0'
    dec edi
    jmp .print_result

.convert_loop:
    mov eax, ecx
    xor edx, edx
    mov ebx, 10
    div ebx
    mov ecx, eax
	
    add dl, '0'
    mov [edi], dl
    dec edi

    test ecx, ecx
    jnz .convert_loop

.print_result:
    inc edi

    mov edx, result + 14
    sub edx, edi

    push edx
    push edi

    ; Imprime "Resultado: "
    mov eax, 4
    mov ebx, 1
    mov ecx, msgresult
    mov edx, lmsgresult
    int 0x80

    ; Imprime o Sinal (+ ou -)
    mov eax, 4
    mov ebx, 1
    mov ecx, sinalr
    mov edx, 1
    int 0x80

    pop edi
    pop edx

    ; Imprime o Valor Numérico Limpo
    mov eax, 4
    mov ebx, 1
    mov ecx, edi
    int 0x80

    mov eax, 4
    mov ebx, 1
    mov ecx, nlinha
    mov edx, lnlinha
    int 0x80
	
    ; -----------------------------------------------------------------
    ; pergunta se quer finalizar ou continuar as operações
    ; -----------------------------------------------------------------
    mov eax, 4
    mov ebx, 1
    mov ecx, msgnovo
    mov edx, lmsgnovo
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, opcao_sair
    mov edx, 4
    int 0x80

    mov al, byte [opcao_sair]
    cmp al, 'n'
    je fim
    cmp al, 'N'
    je fim

    jmp loop_principal

; ---------------------------------------------------------------------
; tratamento de erro
; ---------------------------------------------------------------------
erro:
    mov eax, 4
    mov ebx, 1
    mov ecx, msgerro
    mov edx, lmsgerro
    int 0x80
    jmp loop_principal

; ---------------------------------------------------------------------
; encerramento
; ---------------------------------------------------------------------
fim:
    mov eax, 1
    int 0x80
