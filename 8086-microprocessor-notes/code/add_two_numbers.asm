; Program: Add two 8-bit numbers in 8086
; Purpose: Simple example for repo (register + memory, basic structure)

.MODEL SMALL
.STACK 100h
.DATA
    num1 DB 25h      ; first number
    num2 DB 13h      ; second number
    sum  DB ?        ; result

.CODE
MAIN PROC
    MOV AX, @DATA    ; initialize DS
    MOV DS, AX

    MOV AL, num1     ; AL = num1
    ADD AL, num2     ; AL = AL + num2
    MOV sum, AL      ; store result in memory

    MOV AH, 4Ch      ; return to DOS
    INT 21h
MAIN ENDP
END MAIN
