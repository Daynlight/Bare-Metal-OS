; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "core.asm"



os.on_start:
  call cls 
  mov si, start_msg
  call print_cstr
  ret

os.on_update:
  ret

os.on_end:
  mov si, end_msg
  call print_cstr
  ret

start_msg db "on_start", 13, 10, 0
end_msg   db "on_end", 13, 10, 0
