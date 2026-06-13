org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A ; lien break (carriage return + line feed)  

start:
    jmp main

;print a string to the screen
puts:
    ;save registers we will modify
    push si
    push ax

.loop:
    lodsb       ; Load byte into AL, advance ESI
    or al, al   ; Check for null terminator
    jz .done

    mov ah, 0x0E ; BIOS teletype function
    int 0x10     ; Call BIOS video interrupt

    jmp .loop

.done:
    pop ax
    pop si
    ret

main:
    ;setup data segments
    mov ax, 0x0000
    mov ds, ax
    mov es, ax

    ;setup stack
    mov ax, 0x0000
    mov ss, ax
    mov sp, 0x7C00

    ;print message
    mov si, msg_hello
    call puts

    hlt

.halt:
    jmp .halt

msg_hello: db 'Hello, Jacob!', ENDL, 0

times 510-($-$$) db 0
dw 0AA55h