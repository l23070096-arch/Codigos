INCLUDE Irvine32.inc

.data
titulo BYTE "========== SISTEMA BASICO ==========",0
linea BYTE "------------------------------------",0

msg1 BYTE "Ingrese numero 1: ",0
msg2 BYTE "Ingrese numero 2: ",0
msg3 BYTE "Ingrese numero 3: ",0
msg4 BYTE "Ingrese numero 4: ",0

errorMsg BYTE "Error: solo numeros positivos!",0

resSuma BYTE "Suma: ",0
resMulti BYTE "Multiplicacion: ",0
resProm BYTE "Promedio: ",0

repetirMsg BYTE "Desea repetir? (1=Si / 0=No): ",0

num1 DWORD ?
num2 DWORD ?
num3 DWORD ?
num4 DWORD ?

suma DWORD ?
multi DWORD ?
prom DWORD ?

.code
main PROC

inicioPrograma:

    ; ===== ENCABEZADO =====
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    mov edx, OFFSET linea
    call WriteString
    call Crlf

; ===== CAPTURA CON CICLO =====
captura:

    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    cmp eax, 0
    jl error
    mov num1, eax

    mov edx, OFFSET msg2
    call WriteString
    call ReadInt
    cmp eax, 0
    jl error
    mov num2, eax

    mov edx, OFFSET msg3
    call WriteString
    call ReadInt
    cmp eax, 0
    jl error
    mov num3, eax

    mov edx, OFFSET msg4
    call WriteString
    call ReadInt
    cmp eax, 0
    jl error
    mov num4, eax

    jmp operaciones

error:
    mov edx, OFFSET errorMsg
    call WriteString
    call Crlf
    jmp captura   ;ciclo 1

; ===== OPERACIONES =====
operaciones:

    ; SUMA
    mov eax, num1
    add eax, num2
    add eax, num3
    add eax, num4
    mov suma, eax

    ; MULTIPLICACION
    mov eax, num1
    imul num2
    imul num3
    imul num4
    mov multi, eax

    ; PROMEDIO
    mov eax, suma
    mov ebx, 4
    cdq
    idiv ebx
    mov prom, eax

; ===== SALIDA =====
    call Crlf
    mov edx, OFFSET linea
    call WriteString
    call Crlf

    mov edx, OFFSET resSuma
    call WriteString
    mov eax, suma
    call WriteInt
    call Crlf

    mov edx, OFFSET resMulti
    call WriteString
    mov eax, multi
    call WriteInt
    call Crlf

    mov edx, OFFSET resProm
    call WriteString
    mov eax, prom
    call WriteInt
    call Crlf

    mov edx, OFFSET linea
    call WriteString
    call Crlf

; ===== CICLO 2 (REPETIR) =====
    mov edx, OFFSET repetirMsg
    call WriteString
    call ReadInt
    cmp eax, 1
    je inicioPrograma   ;ciclo 2

    exit

main ENDP
END main