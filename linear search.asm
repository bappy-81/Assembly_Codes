.MODEL SMALL
.STACK 100H

.DATA
    ARRAY   DB 5 DUP(?)
    MSG1    DB 'Enter 5 numbers: $'
    MSG2    DB 13, 10, 'Enter search value: $'
    MSG3    DB 13, 10, 'Found$'
    MSG4    DB 13, 10, 'Not Found$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    MOV SI, 0
    MOV CX, 5

INPUT_LOOP:
    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV ARRAY[SI], AL
    INC SI
    LOOP INPUT_LOOP

    MOV AH, 09H
    LEA DX, MSG2
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV BL, AL

    MOV SI, 0
    MOV CX, 5

SEARCH_LOOP:
    MOV AL, ARRAY[SI]
    CMP AL, BL
    JE  FOUND_TARGET
    INC SI
    LOOP SEARCH_LOOP

    MOV AH, 09H
    LEA DX, MSG4
    INT 21H
    JMP EXIT_PROGRAM

FOUND_TARGET:
    MOV AH, 09H
    LEA DX, MSG3
    INT 21H

EXIT_PROGRAM:
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN