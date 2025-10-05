INCLUDE Irvine32.inc

.data
; ---- Hotel Room Information ----
RoomMenu   BYTE "1. Single Room - 500 per night",0Dh,0Ah,
              "2. Double Room - 900 per night",0Dh,0Ah,
              "3. Suite - 1500 per night",0Dh,0Ah,0
RoomPrices DWORD 500, 900, 1500   ; prices for Single, Double, Suite

; ---- Prompts ----
AskRoomType BYTE "Choose room type (1-3): ",0
AskNights   BYTE "Enter number of nights (1-30): ",0

; ---- Summary ----
MsgRoomTotal BYTE "Total Room Cost: ",0

; ---- Storage ----
RoomChoice  DWORD ?
Nights      DWORD ?
RoomCost    DWORD ?

.code
main PROC
    ; Display room menu
    mov  edx, OFFSET RoomMenu
    call WriteString
    call Crlf

    ; Ask for room type
    mov  edx, OFFSET AskRoomType
    call WriteString
    call ReadInt
    mov  RoomChoice, eax     ; save room choice (1–3)

    ; Ask for nights
    mov  edx, OFFSET AskNights
    call WriteString
    call ReadInt
    mov  Nights, eax         ; save nights (1–30)

    ; Calculate room cost:
    ; RoomChoice is 1–3, need index into RoomPrices
    mov  eax, RoomChoice
    dec  eax                 ; convert to 0–2 index
    mov  ebx, TYPE RoomPrices ; size of each entry = 4
    mul  ebx                 ; eax = index * 4
    mov  esi, OFFSET RoomPrices
    add  esi, eax
    mov  eax, [esi]          ; eax = price of chosen room
    mov  ebx, Nights
    mul  ebx                 ; eax = price * nights
    mov  RoomCost, eax

    ; Display total
    mov  edx, OFFSET MsgRoomTotal
    call WriteString
    mov  eax, RoomCost
    call WriteInt
    call Crlf

    exit
main ENDP
END main
