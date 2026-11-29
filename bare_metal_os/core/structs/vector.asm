; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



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

