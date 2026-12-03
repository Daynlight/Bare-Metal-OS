; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "core/core.asm"
%include "hardware/hardware.asm"

%ifdef RUN_TESTS
%include "tests/tests.asm"
%endif



; ==================== ;
; ======= data ======= ;
; ==================== ;
section .data
  os.on_start.welcome_msg db "Welcome to Bare Metal OS", 13, 10, 0 
  
  os.on_update.prompt_msg db "> ", 0
  os.on_update.exit_cmd db "exit", 0
  os.on_update.buf times 64 db 0

  os.on_end.exit_msg db "Bye", 13, 10, 0



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  os.on_start:
    HEAP.init

    PRINT.cls
    PRINT.cstr.color os.on_start.welcome_msg, PRINT.color.COLOR_BLUE
     
    ret

  os.on_update:
    PRINT.cstr.color os.on_update.prompt_msg, PRINT.color.COLOR_BLUE
    SCAN.read_line os.on_update.buf
    CSTR.cmp os.on_update.buf, os.on_update.exit_cmd
    jc .done
    jmp os.on_update
  
  .done:
    ret
  
  os.on_end:
    PRINT.cstr.color os.on_end.exit_msg, PRINT.color.COLOR_WHITE
    ret
  
