; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%ifdef RUN_TESTS

section .data
  STRUCT.vector tests.vector_testing
  tests.num_buf times 12 db 0

section .text
  run_tests:
    HEAP.init
    
    STRUCT.vector.init tests.vector_testing, 2
    STRUCT.vector.emplace tests.vector_testing, 15
    STRUCT.vector.emplace tests.vector_testing, 20
    STRUCT.vector.emplace tests.vector_testing, 30
    
    mov esi, [tests.vector_testing + 0]
    mov edx, [tests.vector_testing + 4]
    xor ecx, ecx
  
  .loop:
    cmp ecx, edx
    jae .loop_done
  
    mov eax, [esi + ecx * 4]
  
    push ecx
    push edx
    push esi
  
    mov di, tests.num_buf + 10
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
  
    PRINT.cstr.color di, PRINT.color.COLOR_WHITE
    PRINT.nl
  
    pop esi
    pop edx
    pop ecx
  
    inc ecx
    jmp .loop
  
  .loop_done:
    ret

%endif

