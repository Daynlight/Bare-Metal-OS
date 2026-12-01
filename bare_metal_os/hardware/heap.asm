; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ======= data ======= ;
; ==================== ;
section .data
  heap_ptr: dd HEAP_START_ADDR
  heap_end: dd HEAP_START_ADDR + HEAP_SIZE

section .bss
  heap_start: resb HEAP_SIZE



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  heap.init: 
    push eax
    mov eax, [heap_ptr]
    mov dword [eax], 0
    pop eax
    ret

  heap.malloc:  ; edi = payload size, out: eax = out ptr or 0
    push edx
    push edi
    push ecx
    push eax
  
    mov eax, [heap_ptr]
    mov edx, eax
    add edx, edi
    jc .fail
    cmp edx, [heap_end]
    ja .fail
  
    mov [heap_ptr], edx
    jmp .done
  
  .fail:
    xor eax, eax
    ret
  
  .done:
    mov [esp], eax
    pop eax
    pop ecx
    pop edi
    pop edx
    ret

  heap.free: ; esi = ptr to free
    push esi
    push edx
  
    sub esi, HEAP_HEADER_SIZE
    mov dword [esi + 4], 1
  
    mov edx, esi
    add edx, [esi]
    add edx, HEAP_HEADER_SIZE
    cmp edx, [heap_ptr]
    jne .keep
    mov [heap_ptr], esi
  
  .keep:
    pop edx
    pop esi
    ret

