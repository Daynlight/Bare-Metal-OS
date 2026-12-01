; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; ==================== ;
; ======= macro ====== ;
; ==================== ;
%macro SCAN.read_key 1 ; 1 = read buffer
  push di
  push cx
  mov di, %1
  mov cx, 63
  call scan.read_key
  pop cx
  pop di
%endmacro

%macro SCAN.poll_key 1 ; 1 = read buffer
  push di
  push cx
  mov di, %1
  mov cx, 63
  call scan.poll_key
  pop cx
  pop di
%endmacro

%macro SCAN.read_line 1 ; 1 = read buffer
  push di
  push cx
  mov di, %1
  mov cx, 63
  call scan.read_line
  pop cx
  pop di
%endmacro

