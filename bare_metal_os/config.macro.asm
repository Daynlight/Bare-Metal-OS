; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



; === HEAP === ;
%define HEAP_SIZE 65536
%define HEAP_START_ADDR 0x00010000
%define HEAP_HEADER_SIZE 8

; === Print Colors === ;
%define PRINT.color.COLOR_BLACK           0x00
%define PRINT.color.COLOR_BLUE            0x01
%define PRINT.color.COLOR_GREEN           0x02
%define PRINT.color.COLOR_CYAN            0x03
%define PRINT.color.COLOR_RED             0x04
%define PRINT.color.COLOR_MAGENTA         0x05
%define PRINT.color.COLOR_BROWN           0x06
%define PRINT.color.COLOR_LIGHT_GRAY      0x07
%define PRINT.color.COLOR_DARK_GRAY       0x08
%define PRINT.color.COLOR_LIGHT_BLUE      0x09
%define PRINT.color.COLOR_LIGHT_GREEN     0x0A
%define PRINT.color.COLOR_LIGHT_CYAN      0x0B
%define PRINT.color.COLOR_LIGHT_RED       0x0C
%define PRINT.color.COLOR_LIGHT_MAGENTA   0x0D
%define PRINT.color.COLOR_YELLOW          0x0E
%define PRINT.color.COLOR_WHITE           0x0F

