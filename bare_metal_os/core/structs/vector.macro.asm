; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ======= macro ====== ;
; ==================== ;
; === struct === ;
%macro STRUCT.vector 1 ; 1 = name
  %1:
    data_ptr: dd 0
    size: dd 0
    max_size: dd 0
%endmacro



; === functions === ;
%macro STRUCT.vector.init 2 ; 1 = struct ptr, 2 = init size
  push esi
  push ebx
  mov esi, %1
  mov ebx, %2
  call struct.vector.init
  pop ebx
  pop esi
%endmacro

%macro STRUCT.vector.extend 1 ; 1 = struct ptr
  push esi
  mov esi, %1
  call struct.vector.extend
  pop esi
%endmacro

%macro STRUCT.vector.emplace 2 ; 1 = struct ptr, 2 = element
  push esi
  push eax
  mov esi, %1
  mov eax, %2
  call struct.vector.emplace
  pop eax
  pop esi
%endmacro

%macro STRUCT.vector.free 1 ; 1 = struct ptr
  push esi
  mov esi, %1
  call struct.vector.free
  pop esi
%endmacro

