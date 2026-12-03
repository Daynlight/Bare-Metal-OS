; Bare Metal OS
; Copyright 2026 Daynlight
; Licensed under the GNU General.
; See LICENSE file for details.



%include "config.macro.asm"
%include "hardware/hardware.macro.asm"
%include "core/core.macro.asm"

%ifdef RUN_TESTS
%include "tests/tests.macro.asm"
%endif



; ==================== ;
; ====== macros ====== ;
; ==================== ;
%macro OS.on_start 0
  call os.on_start
%endmacro

%macro OS.on_update 0
  call os.on_update
%endmacro

%macro OS.on_end 0
  call os.on_end
%endmacro

