; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



BITS 16
ORG 0x7C00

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
  
  call os.on_start
  call os.on_update
  call os.on_end
  jmp hardware.shutdown

.disk_fail:
  mov ah, 0x0E
  mov al, 'E'
  int 0x10
  jmp $

boot_drive: db 0

times 510 - ($ - $$) db 0
dw 0xAA55

%include "os.asm"

