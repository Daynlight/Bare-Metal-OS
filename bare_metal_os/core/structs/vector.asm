; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ======= HEAP ======= ;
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




; ======= VECTOR ======= ;
%macro STRUCT.vector 1 ; 1 - name
%1:
  data_ptr: dd 0
  size: dd 0
  max_size: dd 0
%endmacro

%macro STRUCT.vector.init 1
  push ecx
  push esi
  push eax

  mov esi, %1
  mov ecx, ebx
  shl ecx, 2 
  HEAP.malloc ecx
  test eax, eax
  jz %%fail

  mov [esi + 0], eax
  mov dword [esi + 4], 0
  mov [esi + 8], ebx
  mov dword [esp], 1
  jmp %%done

%%fail:
  mov dword [esp], 0

%%done:
  pop eax
  pop esi
  pop ecx
%endmacro

%macro STRUCT.vector.extend 1
  push ebx
  push edx
  push ecx
  push edi
  push esi
  push ebp
  push eax

  mov esi, %1
  mov ecx, ebx
  shl ecx, 2
  HEAP.malloc ecx
  test eax, eax
  jz %%fail

  mov edi, eax
  mov edx, [esi + 0]
  mov ecx, [esi + 4]
  xor ebp, ebp 
  test ecx, ecx
  jz %%copied
%%copy:
  mov eax, [edx + ebp * 4]
  mov [edi + ebp * 4], eax
  inc ebp
  cmp ebp, ecx
  jb %%copy
%%copied:
  mov [esi + 0], edi
  mov [esi + 8], ebx
  mov [esp], edi
  jmp %%done

%%fail:
  mov dword [esp], 0

%%done:
  pop eax
  pop ebp
  pop esi
  pop edi
  pop ecx
  pop edx
  pop ebx
%endmacro

%macro STRUCT.vector.emplace 1
  push ebx
  push edx
  push ecx
  push esi
  push eax

  mov esi, %1
  mov ecx, [esi + 4]
  cmp ecx, [esi + 8]
  jb %%has_room

  mov ebx, [esi + 8]
  test ebx, ebx
  jnz %%double
  mov ebx, 2
  jmp %%grow
%%double:
  shl ebx, 1
%%grow:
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
  mov dword [esp], 1
  jmp %%clean_ret

%%oom:
  add esp, 4
  xor eax, eax

%%clean_ret:
  pop esi
  pop ecx
  pop edx
  pop ebx
%endmacro

%macro STRUCT.vector.free 1
  push esi
  push eax
  mov esi, %1
  mov eax, [esi + 0]
  test eax, eax
  jz %%clear
  HEAP.free eax
%%clear:
  mov dword [esi + 0], 0
  mov dword [esi + 4], 0
  mov dword [esi + 8], 0
  pop eax
  pop esi
%endmacro

