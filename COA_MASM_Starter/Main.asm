
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data

titleText BYTE "SENSOR CALIBRATION AND DEVIATION ANALYZER",0

; User Inputs
rawReadings    SDWORD 4 DUP(0)
correction     SDWORD 0
referenceValue SDWORD 0

; Outputs
correctedReadings SDWORD 4 DUP(0)
deviations        SDWORD 4 DUP(0)
totalDeviation    SDWORD 0

; Input Messages
inputLabel     BYTE "Enter raw reading ",0
correctionMsg  BYTE "Enter correction value: ",0
referenceMsg   BYTE "Enter reference value: ",0
continueMsg    BYTE "Enter 1 for new readings or 0 to exit: ",0

; Output Labels
correctedLabel  BYTE "Corrected readings: ",0
deviationsLabel BYTE "Deviations: ",0
totalLabel      BYTE "Total deviation: ",0

.code

main PROC

inputAgain:

    ; Stage 1: Get four readings

    mov esi, OFFSET rawReadings
    mov ecx, LENGTHOF rawReadings
    mov ebx, 1

inputLoop:

    mov edx, OFFSET inputLabel
    call WriteString

    mov eax, ebx
    call WriteDec
    call Crlf

    push ecx
    push esi
    call ReadInt
    pop esi
    pop ecx

    mov [esi], eax

    add esi, TYPE rawReadings
    inc ebx

    loop inputLoop

    ; Get correction

    mov edx, OFFSET correctionMsg
    call WriteString
    call ReadInt
    mov correction, eax

    ; Get reference

    mov edx, OFFSET referenceMsg
    call WriteString
    call ReadInt
    mov referenceValue, eax


    ; Stage 2: Initialize computation

    mov esi, OFFSET rawReadings
    mov edi, OFFSET correctedReadings
    mov ebx, OFFSET deviations

    mov ecx, LENGTHOF rawReadings
    mov totalDeviation, 0


    ; Stage 3: Calculate results

L1:

    ; Corrected = Raw + Correction

    mov eax, [esi]
    add eax, correction
    mov [edi], eax

    ; Deviation = Corrected - Reference

    sub eax, referenceValue
    mov [ebx], eax

    ; Add to total

    add totalDeviation, eax

    ; Move to next elements

    add esi, TYPE rawReadings
    add edi, TYPE correctedReadings
    add ebx, TYPE deviations

    loop L1


    ; Stage 4: Display results

    call Crlf

    mov edx, OFFSET titleText
    call WriteString
    call Crlf
    call Crlf

    COA_PrintArray correctedLabel, correctedReadings, LENGTHOF correctedReadings, TYPE correctedReadings, 1, 0

    COA_PrintArray deviationsLabel, deviations, LENGTHOF deviations, TYPE deviations, 1, 0

    COA_PrintArray totalLabel, totalDeviation, 1, TYPE totalDeviation, 1, 0


    ; Stage 5: Ask whether to continue

askAgain:

    call Crlf

    mov edx, OFFSET continueMsg
    call WriteString

    call ReadInt

    cmp eax, 1
    je inputAgain

    cmp eax, 0
    je exitProgram

    jmp askAgain


exitProgram:

    exit

main ENDP

END main
