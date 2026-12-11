org 0x7C00
bits 16

jmp main

message db 'Hello PLINEX', 0

main:
    mov si, message
    mov ah, 0x0E
    jmp hello

done:
    jmp $

hello:
    lodsb

    cmp al, 0
    je done

    int 0x10
    jmp hello

times 510 - ($ - $$) db 0
dw 0xAA55