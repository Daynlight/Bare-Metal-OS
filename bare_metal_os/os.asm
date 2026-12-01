; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "core/core.asm"
%include "hardware/hardware.asm"



; ==================== ;
; ======= data ======= ;
; ==================== ;
section .data
  os.on_start.welcome_msg db "Welcome to Bare Metal OS", 13, 10, 0 
  STRUCT.vector os.on_start.vector_testing
  os.on_start.num_buf times 12 db 0
  
  os.on_update.prompt_msg db "> ", 0
  os.on_update.exit_cmd db "exit", 0
  os.on_update.buf times 64 db 0

  os.on_end.exit_msg db "Bye", 13, 10, 0



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  os.on_start:
    call print.cls
    mov si, os.on_start.welcome_msg
    mov bl, print.color.COLOR_BLUE
    call print.cstr.color
  
    HEAP.init
  
    STRUCT.vector.init os.on_start.vector_testing, 2
    STRUCT.vector.emplace os.on_start.vector_testing, 15
    STRUCT.vector.emplace os.on_start.vector_testing, 20
    STRUCT.vector.emplace os.on_start.vector_testing, 30
    
    mov esi, [os.on_start.vector_testing + 0]
    mov edx, [os.on_start.vector_testing + 4]
    xor ecx, ecx
  
  .loop:
    cmp ecx, edx
    jae .loop_done
  
    mov eax, [esi + ecx * 4]
  
    push ecx
    push edx
    push esi
  
    mov di, os.on_start.num_buf + 10
    mov byte [di], 0
    mov ebx, 10
  .to_dec:
    xor edx, edx
    div ebx
    add dl, '0'
    dec di
    mov [di], dl
    test eax, eax
    jnz .to_dec
  
    mov si, di
    mov bl, print.color.COLOR_WHITE
    call print.cstr.color
  
    call print.nl
  
    pop esi
    pop edx
    pop ecx
  
    inc ecx
    jmp .loop
  
  .loop_done:
    ret
   
  os.on_update:
    mov bl, print.color.COLOR_BLUE
    mov si, os.on_update.prompt_msg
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
  
  os.on_end:
    mov si, os.on_end.exit_msg
    mov bl, print.color.COLOR_WHITE
    call print.cstr.color
    ret
  
