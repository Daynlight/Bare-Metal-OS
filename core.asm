; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



cls:
  push ax
  push bx
  push cx
  push dx
  mov ah, 0x06
  mov al, 0x00
  mov bh, 0x07
  mov cx, 0x0000
  mov dx, 0x184F
  int 0x10
  mov ah, 0x02
  mov bh, 0x00
  mov dx, 0x0000
  int 0x10
  pop dx
  pop cx
  pop bx
  pop ax
  ret



print_cstr:
  push ax
  push bx
  push si
  mov bh, 0x00
.loop:
  lodsb
  test al, al
  jz .done
  mov ah, 0x0E
  int 0x10
  jmp .loop
.done:
  pop si
  pop bx
  pop ax
  ret

