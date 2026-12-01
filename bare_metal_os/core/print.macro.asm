; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ======= macro ====== ;
; ==================== ;
%macro PRINT.cls 0
  call print.cls
%endmacro

%macro PRINT.nl 0
  call print.nl
%endmacro

%macro PRINT.cstr 1 ; 1 = data_ptr
  push si
  mov si, %1 
  call print.cstr
  pop si
%endmacro

%macro PRINT.cstr.color 2 ; 1 = data_ptr, 2 = color
  push si
  push bx
  mov si, %1
  mov bl, %2
  call print.cstr.color
  pop bx
  pop si
%endmacro

