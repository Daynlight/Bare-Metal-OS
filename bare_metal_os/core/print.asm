; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  print.cls:
    push ax
    push bx
    push cx
    push dx
    mov ah, 0x06
    mov al, 0x00
    mov bh, 0x07
    mov cx, 0x0000
    mov dx, 0x184F
    int 0x10
    mov ah, 0x02
    mov bh, 0x00
    mov dx, 0x0000
    int 0x10
    pop dx
    pop cx
    pop bx
    pop ax
    ret  
  
  print.nl:
    push ax
    push bx
    mov ah, 0x0E
    xor bh, bh
    mov al, 13
    int 0x10
    mov al, 10
    int 0x10
    pop bx
    pop ax
    ret
  
  print.cstr: ; si = data_ptr
    push ax
    push bx
    mov bh, 0x00
  .loop:
    lodsb
    test al, al
    jz .done
    mov ah, 0x0E
    int 0x10
    jmp .loop
  .done:
    pop bx
    pop ax
    ret
  
  print.cstr.color: ; si = data_ptr, bl = color
    push ax
    push bx
    push cx
    push dx
    push si
    mov bh, 0x00
  
  .loop:
    lodsb
    test al, al
    jz .done
    cmp al, 13
    je .cr
    cmp al, 10
    je .lf
    mov ah, 0x09
    mov cx, 1
    int 0x10
    mov ah, 0x03
    int 0x10
    inc dl
    cmp dl, 80
    jb .set_cursor
    xor dl, dl
    inc dh
  
  .cr:
    mov ah, 0x03
    int 0x10
    xor dl, dl
    jmp .set_cursor
  
  .lf:
    mov ah, 0x03
    int 0x10
    inc dh
  
  .set_cursor:
    mov ah, 0x02
    int 0x10
    jmp .loop
  
  .done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

