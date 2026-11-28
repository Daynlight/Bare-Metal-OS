; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



hardware.halt_cpu:
  cli
.loop:
  hlt
  jmp .loop

