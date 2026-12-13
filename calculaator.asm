.MODEL SMALL
.STACK 100H
.DATA
    TITLE_MSG DB 0DH,0AH,'  =============================== $'
    TITLE2 DB 0DH,0AH,'   ARITHMETIC CALCULATOR - 8086 $'
    TITLE3 DB 0DH,0AH,'  =============================== $'
    MENU1 DB 0DH,0AH,'  1. Addition (+) $'
    MENU2 DB 0DH,0AH,'  2. Subtraction (-) $'
    MENU3 DB 0DH,0AH,'  3. Multiplication (*) $'
    MENU4 DB 0DH,0AH,'  4. Division (/) $'
    MENU5 DB 0DH,0AH,'  5. Exit $'
    CHOICE_MSG DB 0DH,0AH,0DH,0AH,'  Enter Your Choice (1-5): $'
    NUM1_MSG DB 0DH,0AH,'  Enter First Number (0-99): $'
    NUM2_MSG DB 0DH,0AH,'  Enter Second Number (0-99): $'
    RESULT_MSG DB 0DH,0AH,'  Result = $'
    CONT_MSG DB 0DH,0AH,0DH,0AH,'  Press any key to continue...$'
    ERROR_ZERO DB 0DH,0AH,'  ERROR! Division by Zero Not Allowed!$'
    ERROR_CHOICE DB 0DH,0AH,'  Invalid Choice! Please Enter 1-5$'
    BYE_MSG DB 0DH,0AH,0DH,0AH,'  Thank You! Project Completed.$'
    MINUS_SIGN DB '-$'
    NUM1 DW ?
    NUM2 DW ?
    RESULT DW ?
    CHOICE DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

START_MENU:
    ; Screen Clear jaisa effect
    LEA DX, TITLE_MSG
    MOV AH, 09H
    INT 21H
    LEA DX, TITLE2
    MOV AH, 09H
    INT 21H
    LEA DX, TITLE3
    MOV AH, 09H
    INT 21H

    LEA DX, MENU1
    MOV AH, 09H
    INT 21H
    LEA DX, MENU2
    MOV AH, 09H
    INT 21H
    LEA DX, MENU3
    MOV AH, 09H
    INT 21H
    LEA DX, MENU4
    MOV AH, 09H
    INT 21H
    LEA DX, MENU5
    MOV AH, 09H
    INT 21H

    LEA DX, CHOICE_MSG
    MOV AH, 09H
    INT 21H

    ; Choice Input
    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV CHOICE, AL

    CMP CHOICE, 5
    JE EXIT_PROG
    CMP CHOICE, 1
    JL INVALID
    CMP CHOICE, 4
    JG INVALID

    ; Pehla Number Input
    LEA DX, NUM1_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    MOV NUM1, AX

    ; Doosra Number Input
    LEA DX, NUM2_MSG
    MOV AH, 09H
    INT 21H
    CALL READ_NUMBER
    MOV NUM2, AX

    ; Operation Check
    CMP CHOICE, 1
    JE DO_ADD
    CMP CHOICE, 2
    JE DO_SUB
    CMP CHOICE, 3
    JE DO_MUL
    CMP CHOICE, 4
    JE DO_DIV

DO_ADD:
    MOV AX, NUM1
    ADD AX, NUM2
    MOV RESULT, AX
    JMP SHOW_RESULT

DO_SUB:
    MOV AX, NUM1
    SUB AX, NUM2
    MOV RESULT, AX
    JMP SHOW_RESULT

DO_MUL:
    MOV AX, NUM1
    MOV BX, NUM2
    MUL BX
    MOV RESULT, AX
    JMP SHOW_RESULT

DO_DIV:
    CMP NUM2, 0
    JE DIV_ZERO_ERROR
    MOV AX, NUM1
    MOV DX, 0
    MOV BX, NUM2
    DIV BX
    MOV RESULT, AX
    JMP SHOW_RESULT

DIV_ZERO_ERROR:
    LEA DX, ERROR_ZERO
    MOV AH, 09H
    INT 21H
    JMP CONTINUE

INVALID:
    LEA DX, ERROR_CHOICE
    MOV AH, 09H
    INT 21H
    JMP CONTINUE

SHOW_RESULT:
    LEA DX, RESULT_MSG
    MOV AH, 09H
    INT 21H
    MOV AX, RESULT
    CALL PRINT_NUMBER

CONTINUE:
    LEA DX, CONT_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    JMP START_MENU

EXIT_PROG:
    LEA DX, BYE_MSG
    MOV AH, 09H
    INT 21H
    MOV AH, 4CH
    INT 21H

MAIN ENDP

; ---- 2-Digit Number Parhne ka Procedure ----
READ_NUMBER PROC
    MOV BX, 0
    MOV CX, 0
READ_LOOP:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE DONE_READ
    SUB AL, 30H
    MOV AH, 0
    MOV CX, AX
    MOV AX, BX
    MOV DX, 10
    MUL DX
    ADD AX, CX
    MOV BX, AX
    JMP READ_LOOP
DONE_READ:
    MOV AX, BX
    RET
READ_NUMBER ENDP

; ---- Number Print Karne ka Procedure ----
PRINT_NUMBER PROC
    CMP AX, 0
    JGE POSITIVE
    ; Negative hai to - lagao
    PUSH AX
    LEA DX, MINUS_SIGN
    MOV AH, 09H
    INT 21H
    POP AX
    NEG AX
POSITIVE:
    MOV BX, 10
    MOV CX, 0
PUSH_DIGIT:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PUSH_DIGIT
PRINT_DIGIT:
    POP DX
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    LOOP PRINT_DIGIT
    RET
PRINT_NUMBER ENDP

END MAIN