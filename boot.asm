; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



BITS 16
ORG 0x7C00

start:
  xor ax, ax
  mov ds, ax
  mov es, ax
  call os.on_start
  jmp hardware_halt_cpu

%include "os.asm"
%include "hardware.asm"

times 510 - ($ - $$) db 0
dw 0xAA55

