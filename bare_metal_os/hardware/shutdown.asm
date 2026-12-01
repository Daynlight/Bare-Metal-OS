; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  hardware.shutdown:
    mov ax, 0x5300
    xor bx, bx
    int 0x15
    jc .fallback
  
    mov ax, 0x5301
    xor bx, bx
    int 0x15
    jc .fallback
  
    mov ax, 0x5308
    mov bx, 0x0001
    mov cx, 0x0001
    int 0x15
  
    mov ax, 0x5307
    mov bx, 0x0001
    mov cx, 0x0003
    int 0x15
  
  .fallback:
    HARDWARE.halt_cpu

