; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ==== functions ===== ;
; ==================== ;
section .text
  struct.vector.init:  ; esi - struct ptr, ebx = init size
    push ecx
    push eax
  
    mov ecx, ebx
    shl ecx, 2 
    HEAP.malloc ecx, eax
    test eax, eax
    jz .fail
  
    mov [esi + 0], eax
    mov dword [esi + 4], 0
    mov [esi + 8], ebx
    mov dword [esp], 1
    jmp .done
  
  .fail:
    mov dword [esp], 0
  
  .done:
    pop eax
    pop ecx
    ret

  struct.vector.extend: ; esi = struct ptr
    push ebx
    push edx
    push ecx
    push edi
    push ebp
    push eax
  
    mov ecx, ebx
    shl ecx, 2
    HEAP.malloc ecx, eax
    test eax, eax
    jz .fail
  
    mov edi, eax
    mov edx, [esi + 0]
    mov ecx, [esi + 4]
    xor ebp, ebp 
    test ecx, ecx
    jz .copied
  
  .copy:
    mov eax, [edx + ebp * 4]
    mov [edi + ebp * 4], eax
    inc ebp
    cmp ebp, ecx
    jb .copy
  
  .copied:
    mov [esi + 0], edi
    mov [esi + 8], ebx
    mov [esp], edi
    jmp .done
  
  .fail:
    mov dword [esp], 0
  
  .done:
    pop eax
    pop ebp
    pop edi
    pop ecx
    pop edx
    pop ebx
    ret

  struct.vector.emplace: ; esi = struct ptr, eax = element
    push ebx
    push edx
    push ecx
    push eax
  
    mov ecx, [esi + 4]
    cmp ecx, [esi + 8]
    jb .has_room
  
    mov ebx, [esi + 8]
    test ebx, ebx
    jnz .double
    mov ebx, 2
    jmp .grow
  
  .double:
    shl ebx, 1
  
  .grow:
    STRUCT.vector.extend esi
    test eax, eax
    jz .oom
    mov ecx, [esi + 4]
  
  .has_room:
    pop eax
    mov edx, [esi + 0]
    mov [edx + ecx * 4], eax
    inc ecx
    mov [esi + 4], ecx
    mov dword [esp], 1
    jmp .clean_ret
  
  .oom:
    add esp, 4
    xor eax, eax
  
  .clean_ret:
    pop ecx
    pop edx
    pop ebx
    ret

  struct.vector.free: ; esi = struct ptr
    push eax
    mov eax, [esi + 0]
    test eax, eax
    jz .clear
    HEAP.free eax
  
  .clear:
    mov dword [esi + 0], 0
    mov dword [esi + 4], 0
    mov dword [esi + 8], 0
    pop eax
    ret
  
