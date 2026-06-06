.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC
    MOV AH,01H      ; keyboard input function
    INT 21H         ; input first character
    MOV BL,AL       ; store first input

    INT 21H         ; input second character
    MOV CL,AL       ; store second input

    SUB BL,30H      ; ASCII to number
    SUB CL,30H

    ADD BL,CL       ; add numbers

    ADD BL,30H      ; number to ASCII

    MOV AH,02H      ; display output function
    MOV DL,BL
    INT 21H

    MOV AH,4CH      ; terminate program
    INT 21H

MAIN ENDP
END MAIN