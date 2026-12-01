; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ====== macros ====== ;
; ==================== ;
%macro HEAP.init 0
  call heap.init 
%endmacro

%macro HEAP.malloc 2 ; 1 = payload size, 2 = out ptr or 0
  push edi
  mov edi, %1
  call heap.malloc
  mov %2, eax
  pop edi
%endmacro

%macro HEAP.free 1 ; 1 = ptr to free
  push esi
  mov esi, %1
  call heap.free
  pop esi
%endmacro

