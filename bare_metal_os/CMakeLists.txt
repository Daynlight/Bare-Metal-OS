# Bare Metal OS
# Copyright 2026 Daynlight
# Licensed under the GNU General.
# See LICENSE file for details.



cmake_minimum_required(VERSION 3.14)

project(bare_metal_os NONE)

set(BOOT_SRC "${CMAKE_CURRENT_SOURCE_DIR}/boot/boot.asm")
set(APP_SRC  
  "${CMAKE_CURRENT_SOURCE_DIR}/config.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/os.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/os.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/hardware.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/hardware.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/halt.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/halt.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/shutdown.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/shutdown.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/heap.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/hardware/heap.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/core.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/core.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/print.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/print.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/scan.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/scan.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/structs/cstr.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/structs/cstr.macro.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/structs/vector.asm"
  "${CMAKE_CURRENT_SOURCE_DIR}/core/structs/vector.macro.asm"
)
set(OS_IMG "${CMAKE_BINARY_DIR}/os/os.img")

add_custom_command(
  OUTPUT "${OS_IMG}"
  COMMAND nasm -f bin -I "${CMAKE_CURRENT_SOURCE_DIR}/" -o "${OS_IMG}" "${BOOT_SRC}"
  DEPENDS "${BOOT_SRC}" "${APP_SRC}"
  VERBATIM
)

add_custom_target(boot_img ALL DEPENDS "${OS_IMG}")
