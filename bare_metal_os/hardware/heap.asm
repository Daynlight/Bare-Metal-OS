; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%define HEAP_SIZE 65536
%define HEAP_START_ADDR 0x00010000
%define HEAP_HEADER_SIZE 8

section .data
  heap_ptr: dd HEAP_START_ADDR
  heap_end: dd HEAP_START_ADDR + HEAP_SIZE

section .bss
  heap_start: resb HEAP_SIZE

%macro HEAP.init 0
  push eax
  mov eax, [heap_ptr]
  mov dword [eax], 0
  pop eax
%endmacro

%macro HEAP.malloc 1 ; %1 = payload size. out: eax = ptr or 0
  push edx
  push edi
  push ecx
  push eax

  mov edi, %1
  mov eax, [heap_ptr]
  mov edx, eax
  add edx, edi
  jc %%fail
  cmp edx, [heap_end]
  ja %%fail

  mov [heap_ptr], edx
  jmp %%done

%%fail:
  xor eax, eax

%%done:
  mov [esp], eax
  pop eax
  pop ecx
  pop edi
  pop edx
%endmacro

%macro HEAP.free 1
  push esi
  push edx

  mov esi, %1
  sub esi, HEAP_HEADER_SIZE
  mov dword [esi + 4], 1

  mov edx, esi
  add edx, [esi]
  add edx, HEAP_HEADER_SIZE
  cmp edx, [heap_ptr]
  jne %%keep
  mov [heap_ptr], esi
%%keep:

  pop edx
  pop esi
%endmacro
