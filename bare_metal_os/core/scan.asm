; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  scan.read_key: ; di = read buffer
    push bx
    push cx
    push dx
    mov ah, 0x00
    int 0x16
    pop dx
    pop cx
    pop bx
    ret
    
  scan.poll_key: ; di = read buffer
    mov ah, 0x01
    int 0x16
    ret
  
  scan.read_line: ; di = read buffer
    push ax
    push bx
    push cx
    push dx
    push di
    xor bx, bx
  
  .loop:
    mov ah, 0x00
    int 0x16
    cmp al, 0x0D
    je .done
    cmp al, 0x08
    je .backspace
    cmp al, 0x20
    jb .loop
    cmp bx, cx
    jae .loop
    mov [di + bx], al
    inc bx
    mov ah, 0x0E
    push bx
    xor bh, bh
    int 0x10
    pop bx
    jmp .loop
  
  .backspace:
    test bx, bx
    jz .loop
    dec bx
    mov byte [di + bx], 0
    push bx
    xor bh, bh
    mov ah, 0x0E
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    pop bx
    jmp .loop
  
  .done:
    mov byte [di + bx], 0
    push bx
    xor bh, bh
    mov ah, 0x0E
    mov al, 13
    int 0x10
    mov al, 10
    int 0x10
    pop bx
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret
  
