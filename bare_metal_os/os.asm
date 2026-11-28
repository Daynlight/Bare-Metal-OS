; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "core/core.asm"
%include "hardware/hardware.asm"



os.on_start.welcome_msg db "Welcome to Bare Metal OS", 13, 10, 0
os.on_start:
  call print.cls 
  mov si, os.on_start.welcome_msg
  mov bl, print.color.COLOR_BLUE
  call print.cstr.color
  ret

os.on_update.prompt_msg db "> ", 0
os.on_update.exit_cmd db "exit", 0
os.on_update.buf times 64 db 0
os.on_update:
  mov si, os.on_update.prompt_msg
  mov bl, print.color.COLOR_BLUE
  call print.cstr.color
  mov di, os.on_update.buf
  mov cx, 63
  call scan.read_line
  mov si, os.on_update.buf
  mov di, os.on_update.exit_cmd
  call cstr.cmp
  jc .done
  jmp os.on_update

.done:
  ret

os.on_end.exit_msg db "Bye", 13, 10, 0
os.on_end:
  mov si, os.on_end.exit_msg
  mov bl, print.color.COLOR_WHITE
  call print.cstr.color
  ret

