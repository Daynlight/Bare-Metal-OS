; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "os.macro.asm"



BITS 16
ORG 0x7C00



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti
    mov [boot_drive], dl
    mov ah, 0x02
    mov al, 3
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]
    mov bx, 0x7E00
    int 0x13
    jc .disk_fail
   
%ifdef RUN_TESTS
    TESTS.run
    HARDWARE.halt_cpu
%else
    OS.on_start
    OS.on_update
    OS.on_end
    HARDWARE.shutdown
%endif

  .disk_fail:
    mov bl, ah
    mov ah, 0x0E
    mov al, 'E'
    int 0x10
    mov al, 4 + '0'
    int 0x10
    mov al, ':'
    int 0x10
    mov al, bl
    shr al, 4
    add al, '0'
    cmp al, '9'
    jbe .hi_ok
    add al, 7
  .hi_ok:
    int 0x10
    mov al, bl
    and al, 0x0F
    add al, '0'
    cmp al, '9'
    jbe .lo_ok
    add al, 7
  .lo_ok:
    int 0x10
    jmp $



; ==================== ;
; ======= data ======= ;
; ==================== ;
boot_drive: db 0
times 510 - ($ - $$) db 0
dw 0xAA55



%include "os.asm"

