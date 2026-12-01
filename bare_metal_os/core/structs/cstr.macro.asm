; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ======= macro ====== ;
; ==================== ;
%macro CSTR.cmp 2 ; 1 = first ptr, 2 = second ptr
  push si
  push di
  mov si, %1
  mov di, %2
  call cstr.cmp
  pop di
  pop si
%endmacro

