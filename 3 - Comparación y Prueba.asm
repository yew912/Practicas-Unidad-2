; Nombre: Jesus Eduardo Diaz Gastelum
; Docente: Jose Luis Medina Jimenez
; Materia: Lenguajes de Interfaz
; Horario: 10 - 11
; Descripción: Programa que evalúa comparaciones de valores y su efecto en las banderas del procesador.

INCLUDE Irvine32.inc

.data

.code
main PROC
    ; CONDICION 1: ZERO FLAG (ZF)
    mov ebx, 1
    ; comparamos el contenido de EBX con 1, si son iguales se activa la bandera ZF
    cmp ebx, 1
    ; dumpRegs es una rutina que imprime el contenido de los registros y las banderas
    call DumpRegs

    ; 01h = 00000001b equivalente a 1 en decimal, por lo que la bandera ZF se activa
    mov eax, 01h
    cmp eax, ebx
    call DumpRegs

    ; 1111111b = 127 en decimal; al comparar cl consigo mismo el resultado es 0 y se activa ZF
    mov cl, 1111111b
    cmp cl, cl
    call DumpRegs

    ; CONDICION 2: SIGN FLAG (SF)
    ; la sign flag se activa cuando el resultado de una operacion es negativo (bit mas significativo en 1)
    mov eax, 0
    mov ebx, 0
    ; al es un registro de 8 bits (-128 a 127), se le asigna -5
    mov al, -5
    ; bl es un registro de 8 bits (-128 a 127), se le asigna 1
    mov bl, 1
    cmp al, bl
    call DumpRegs

    ; CONDICION 3: CARRY FLAG (CF)
    ; el carry flag se activa cuando hay un acarreo en una operacion aritmetica sin signo
    mov eax, 0
    mov ebx, 0
    mov al, 255
    add al, 1
    call DumpRegs

    ; CASO 4: OVERFLOW FLAG (OF)
    ; el overflow flag se activa cuando hay desbordamiento en operaciones con signo (-128 a 127 en 8 bits)
    mov eax, 0
    mov ebx, 0
    mov al, -128
    mov bl, 1
    cmp al, bl
    call DumpRegs

    ; CASO 5: TEST
    ; test realiza una operacion AND bit a bit sin modificar el destino y actualiza las banderas ZF y SF
    mov eax, 5      ; 00000101b
    test eax, 1
    call DumpRegs

    mov eax, 0
    mov al, 10000000b
    test al, al
    call DumpRegs

    exit
main ENDP
END main
