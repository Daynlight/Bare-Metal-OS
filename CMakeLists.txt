cmake_minimum_required(VERSION 3.14)

project(asm LANGUAGES C)

set(ASM_SRC "${CMAKE_CURRENT_SOURCE_DIR}/main.asm")
set(ASM_OBJ_DIR "${CMAKE_CURRENT_BINARY_DIR}/asm_obj")
set(ASM_OBJ "${ASM_OBJ_DIR}/main.asm.o")

file(MAKE_DIRECTORY "${ASM_OBJ_DIR}")

add_custom_command(
  OUTPUT "${ASM_OBJ}"
  COMMAND nasm -f elf64 -o "${ASM_OBJ}" "${ASM_SRC}"
  DEPENDS "${ASM_SRC}"
  VERBATIM
)

add_custom_target(asm_build ALL DEPENDS "${ASM_OBJ}")
add_custom_command(
  TARGET asm_build POST_BUILD
  COMMAND ld "${ASM_OBJ}" -o "${CMAKE_CURRENT_BINARY_DIR}/asm_app"
  VERBATIM
)

