; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



print.color.COLOR_BLACK         equ 0x00
print.color.COLOR_BLUE          equ 0x01
print.color.COLOR_GREEN         equ 0x02
print.color.COLOR_CYAN          equ 0x03
print.color.COLOR_RED           equ 0x04
print.color.COLOR_MAGENTA       equ 0x05
print.color.COLOR_BROWN         equ 0x06
print.color.COLOR_LIGHT_GRAY    equ 0x07
print.color.COLOR_DARK_GRAY     equ 0x08
print.color.COLOR_LIGHT_BLUE    equ 0x09
print.color.COLOR_LIGHT_GREEN   equ 0x0A
print.color.COLOR_LIGHT_CYAN    equ 0x0B
print.color.COLOR_LIGHT_RED     equ 0x0C
print.color.COLOR_LIGHT_MAGENTA equ 0x0D
print.color.COLOR_YELLOW        equ 0x0E
print.color.COLOR_WHITE         equ 0x0F



print.cls:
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



print.nl:
  push ax
  push bx
  mov ah, 0x0E
  xor bh, bh
  mov al, 13
  int 0x10
  mov al, 10
  int 0x10
  pop bx
  pop ax
  ret



print.cstr:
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



print.cstr.color:
  push ax
  push bx
  push cx
  push dx
  push si
  mov bh, 0x00

.loop:
  lodsb
  test al, al
  jz .done
  cmp al, 13
  je .cr
  cmp al, 10
  je .lf
  mov ah, 0x09
  mov cx, 1
  int 0x10
  mov ah, 0x03
  int 0x10
  inc dl
  cmp dl, 80
  jb .set_cursor
  xor dl, dl
  inc dh

.cr:
  mov ah, 0x03
  int 0x10
  xor dl, dl
  jmp .set_cursor

.lf:
  mov ah, 0x03
  int 0x10
  inc dh

.set_cursor:
  mov ah, 0x02
  int 0x10
  jmp .loop

.done:
  pop si
  pop dx
  pop cx
  pop bx
  pop ax
  ret

