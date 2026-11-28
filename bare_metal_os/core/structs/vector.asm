; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ======= HEAP ======= ;
%define HEAP_SIZE 65536
%define HEAP_START_ADDR 0x00010000

section .data
  heap_ptr: dd HEAP_START_ADDR
  heap_end: dd HEAP_START_ADDR + HEAP_SIZE

section .bss
  heap_start: resb HEAP_SIZE

%macro HEAP.malloc 0
  add eax, 3
  and eax, ~3
  mov ecx, [heap_ptr]
  mov edx, ecx
  add edx, eax
  cmp edx, [heap_end]
  ja %%oom
  mov [heap_ptr], edx
  mov eax, ecx
  jmp %%done
%%oom:
  xor eax, eax
%%done:
%endmacro



; ======= VECTOR ======= ;
%macro STRUCT.vector 1 ; 0 - name
%1:
  data_ptr: dd 0
  size: dd 0
  max_size: dd 0
%endmacro

%macro STRUCT.vector.init 1
  mov esi, %1
  mov eax, ebx
  shl eax, 2
  HEAP.malloc
  test eax, eax
  jz %1.fail

  mov [esi + 0], eax
  mov dword [esi + 4], 0
  mov [esi + 8], ebx
  jmp %1.done

%1.fail:
  xor eax, eax

%1.done:
%endmacro

%macro STRUCT.vector.extend 1
  mov esi, %1
  mov eax, ebx
  shl eax, 2
  HEAP.malloc
  test eax, eax
  jz %%fail

  mov edi, eax
  mov edx, [esi + 0]
  mov ecx, [esi + 4]
  test ecx, ecx
  jz %%no_copy

  xor eax, eax
%%copy_loop:
  mov ebp, [edx + eax * 4]
  mov [edi + eax * 4], ebp
  inc eax
  cmp eax, ecx
  jb %%copy_loop

%%no_copy:
  mov [esi + 0], edi
  mov [esi + 8], ebx
  mov eax, edi
  jmp %%done

%%fail:
  xor eax, eax

%%done:
%endmacro

%macro STRUCT.vector.emplace 1
  push eax
  mov esi, %1
  mov ecx, [esi + 4]
  cmp ecx, [esi + 8]
  jb %%has_room

  mov ebx, [esi + 8]
  test ebx, ebx
  jnz %%double_cap
  mov ebx, 2
  jmp %%do_extend
%%double_cap:
  shl ebx, 1
%%do_extend:
  STRUCT.vector.extend %1
  test eax, eax
  jz %%oom

  mov esi, %1
  mov ecx, [esi + 4]

%%has_room:
  pop eax
  mov edx, [esi + 0]
  mov [edx + ecx * 4], eax
  inc ecx
  mov [esi + 4], ecx
  mov eax, 1
  jmp %%done

%%oom:
  add esp, 4
  xor eax, eax

%%done:
%endmacro



