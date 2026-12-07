; COAOutput.inc - Stage 4A, v1.0
; Instructor-supplied output infrastructure only. IA-32 / Irvine32.
; Include AFTER Irvine32.inc. Do not modify for an assessed project.
; All arguments are assembler-time expressions or named data symbols.
; nItems > 0, elemBytes = 1/2/4, signedMode = 0/1, hexMode = 0/1.
; Hex requires signedMode=0. Caller guarantees allocated buffer bounds.
; Preserves EAX, EBX, ECX, EDX, ESI, EDI, EBP and net ESP.
; Does NOT preserve EFLAGS. Output only after computation/flag capture.
IFNDEF COA_OUTPUT_INCLUDED
COA_OUTPUT_INCLUDED EQU 1

COA_PrintArray MACRO labelVar:REQ, arr:REQ, nItems:REQ, elemBytes:REQ, signedMode:REQ, hexMode:REQ
    LOCAL nextItem
    IF (nItems LE 0)
        .ERR <COA_PrintArray: count must be positive>
        EXITM
    ENDIF
    IF (elemBytes NE 1) AND (elemBytes NE 2) AND (elemBytes NE 4)
        .ERR <COA_PrintArray: element size must be 1, 2, or 4>
        EXITM
    ENDIF
    IF (signedMode NE 0) AND (signedMode NE 1)
        .ERR <COA_PrintArray: signedMode must be 0 or 1>
        EXITM
    ENDIF
    IF (hexMode NE 0) AND (hexMode NE 1)
        .ERR <COA_PrintArray: hexMode must be 0 or 1>
        EXITM
    ENDIF
    IF (hexMode EQ 1) AND (signedMode NE 0)
        .ERR <COA_PrintArray: hexadecimal mode requires unsigned extension>
        EXITM
    ENDIF

    pushad
    mov edx,OFFSET labelVar
    call WriteString
    mov esi,OFFSET arr
    mov ecx,nItems
nextItem:
    IF elemBytes EQ 1
        IF signedMode EQ 1
            movsx eax,BYTE PTR [esi]
        ELSE
            movzx eax,BYTE PTR [esi]
        ENDIF
    ELSEIF elemBytes EQ 2
        IF signedMode EQ 1
            movsx eax,WORD PTR [esi]
        ELSE
            movzx eax,WORD PTR [esi]
        ENDIF
    ELSE
        mov eax,DWORD PTR [esi]
    ENDIF

    ; Protect loop state independently of Irvine routine clobbers.
    pushad
    IF hexMode EQ 1
        call WriteHex
    ELSEIF signedMode EQ 1
        call WriteInt
    ELSE
        call WriteDec
    ENDIF
    mov al,' '
    call WriteChar
    popad

    add esi,elemBytes
    loop nextItem
    call Crlf
    popad
ENDM

COA_PrintText MACRO labelVar:REQ, stringVar:REQ
    pushad
    mov edx,OFFSET labelVar
    call WriteString
    mov edx,OFFSET stringVar
    call WriteString
    call Crlf
    popad
ENDM
ENDIF
