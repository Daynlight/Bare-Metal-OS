; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  cstr.cmp:
    push ax
    push si
    push di
  
  .loop:
    mov al, [si]
    cmp al, [di]
    jne .not_equal
    test al, al
    jz .equal
    inc si
    inc di
    jmp .loop
  
  .not_equal:
    clc
    jmp .done
  
  .equal:
    stc
  
  .done:
    pop di
    pop si
    pop ax
    ret
  
