INCLUDE Irvine32.inc

; =========================
; MACROS
; =========================
print MACRO texto
    mov edx, OFFSET texto
    call WriteString
ENDM

salto MACRO
    call Crlf
ENDM

; =========================
; DATOS
; =========================
.data
titulo BYTE "========== SISTEMA DE OPERACIONES ==========",0
menu BYTE "1) Suma  2) Multiplicacion  3) Promedio  4) Mayor  0) Salir",0
linea BYTE "--------------------------------------------",0

msg1 BYTE "Ingrese numero 1: ",0
msg2 BYTE "Ingrese numero 2: ",0
msg3 BYTE "Ingrese numero 3: ",0
msg4 BYTE "Ingrese numero 4: ",0

errorMsg BYTE "Error: solo numeros positivos!",0
opcionMsg BYTE "Seleccione una opcion: ",0
repetirMsg BYTE "Desea continuar? (1=Si / 0=No): ",0

resMsg BYTE "Resultado: ",0

num1 DWORD ?
num2 DWORD ?
num3 DWORD ?
num4 DWORD ?

resultado DWORD ?
opcion DWORD ?

; =========================
; CODIGO
; =========================
.code

; ====== CAPTURA ======
capturar PROC
inicioCaptura:
    print msg1
    call ReadInt
    cmp eax, 0
    jl error
    mov num1, eax

    print msg2
    call ReadInt
    cmp eax, 0
    jl error
    mov num2, eax

    print msg3
    call ReadInt
    cmp eax, 0
    jl error
    mov num3, eax

    print msg4
    call ReadInt
    cmp eax, 0
    jl error
    mov num4, eax

    ret

error:
    print errorMsg
    salto
    jmp inicioCaptura
capturar ENDP

; ====== OPERACIONES ======
suma PROC
    mov eax, num1
    add eax, num2
    add eax, num3
    add eax, num4
    mov resultado, eax
    ret
suma ENDP

multi PROC
    mov eax, num1
    imul num2
    imul num3
    imul num4
    mov resultado, eax
    ret
multi ENDP

promedio PROC
    mov eax, num1
    add eax, num2
    add eax, num3
    add eax, num4
    mov ebx, 4
    cdq
    idiv ebx
    mov resultado, eax
    ret
promedio ENDP

mayor PROC
    mov eax, num1

    cmp num2, eax
    jle siguiente1
    mov eax, num2
siguiente1:

    cmp num3, eax
    jle siguiente2
    mov eax, num3
siguiente2:

    cmp num4, eax
    jle finMayor
    mov eax, num4

finMayor:
    mov resultado, eax
    ret
mayor ENDP

; ====== MOSTRAR RESULTADO ======
mostrar PROC
    salto
    print linea
    salto

    print resMsg
    mov eax, resultado
    call WriteInt
    salto

    print linea
    salto
    ret
mostrar ENDP

; ====== MAIN ======
main PROC

inicioPrograma:

    ; Encabezado
    print titulo
    salto
    print linea
    salto

    call capturar

menuLoop:
    salto
    print menu
    salto
    print opcionMsg
    call ReadInt
    mov opcion, eax

    cmp opcion, 1
    je opSuma
    cmp opcion, 2
    je opMulti
    cmp opcion, 3
    je opProm
    cmp opcion, 4
    je opMayor
    cmp opcion, 0
    je salir

    ; opcion invalida
    jmp menuLoop

opSuma:
    call suma
    call mostrar
    jmp repetir

opMulti:
    call multi
    call mostrar
    jmp repetir

opProm:
    call promedio
    call mostrar
    jmp repetir

opMayor:
    call mayor
    call mostrar
    jmp repetir

repetir:
    print repetirMsg
    call ReadInt
    cmp eax, 1
    je inicioPrograma   ; ciclo principal
    jmp salir

salir:
    exit

main ENDP
END main