.MODEL SMALL
.STACK 100H
.DATA
.CODE

MAIN PROC

    MOV AH,1
    INT 21H
    SUB AL,48
    MOV BL,10
    MUL BL        
    MOV BH,AL   

    MOV AH,1
    INT 21H
    SUB AL,48
    ADD BH,AL  

    MOV AH,1
    INT 21H
    SUB AL,48
    MOV BL,10
    MUL BL
    MOV CL,AL

    MOV AH,1
    INT 21H
    SUB AL,48
    ADD CL,AL 

    MOV AL,BH
    MUL CL
    
    MOV BX, 10
    XOR CX,CX
 
 P:
    XOR DX,DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX,0
    JNE P
O:
    POP DX
    ADD DL,48
    MOV AH,2
    INT 21H
    LOOP O    







MAIN ENDP
END MAIN