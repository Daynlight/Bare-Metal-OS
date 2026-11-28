<div align=center>

# Bare Metal OS 

</div>



## About



## TOC
<!-- vim-markdown-toc GFM -->

* [Compile and Run](#compile-and-run)
* [Usage](#usage)
    * [Root (`boot.asm`, `os.asm`)](#root-bootasm-osasm)
        * [`start`](#start)
        * [`os.on_start`](#oson_start)
        * [`os.on_update`](#oson_update)
        * [`os.on_end`](#oson_end)
    * [Core (`core/`)](#core-core)
        * [`print.cls`](#printcls)
        * [`print.nl`](#printnl)
        * [`print.cstr`](#printcstr)
        * [`print.cstr.color`](#printcstrcolor)
        * [`scan.read_key`](#scanread_key)
        * [`scan.poll_key`](#scanpoll_key)
        * [`scan.read_line`](#scanread_line)
        * [`cstr.cmp`](#cstrcmp)
    * [Hardware (`hardware/`)](#hardware-hardware)
        * [`hardware.shutdown`](#hardwareshutdown)
        * [`hardware.halt_cpu`](#hardwarehalt_cpu)

<!-- vim-markdown-toc -->



## Compile and Run
```bash
cmake -S . -B build/ -G Ninja && cmake --build build/ && qemu-system-x86_64 -drive format=raw,file=build/os/os.img
```



## Usage
### Root (`boot.asm`, `os.asm`)
#### `start`
* **Does:** Sets segment registers to `0`, runs `os.on_start`, `os.on_update`, and `os.on_end`, then jumps to `hardware.shutdown`.
* **Registers used:** `AX` (zeroed to set segment registers), `DS` (data segment set to `0`), `ES` (extra segment set to `0`).
* **Saved:** None.

#### `os.on_start`
* **Does:** Clears the screen and prints the welcome message in blue.
* **Registers used:** `SI` (welcome string pointer), `BL` (`COLOR_BLUE` attribute).
* **Saved:** None directly.

#### `os.on_update`
* **Does:** Prints `> `, reads a line into the buffer, compares with `"exit"`, and loops until equal (`CF = 1`).
* **Registers used:** `BL` (`COLOR_BLUE` attribute), `SI` (prompt pointer, then buffer pointer), `DI` (buffer pointer, then exit command pointer), `CX` (max input length `63`).
* **Saved:** None directly.

#### `os.on_end`
* **Does:** Prints the exit message in white.
* **Registers used:** `SI` (exit string pointer), `BL` (`COLOR_WHITE` attribute).
* **Saved:** None directly.



### Core (`core/`)
#### `print.cls`
* **Does:** Clears the full `25x80` screen (`0x184F`) with attribute `0x07` and moves cursor to `(0, 0)`.
* **Registers used:** `AX` (`0x0600` scroll, `0x0200` cursor position), `BX` (`BH` fill/page), `CX` (`0x0000` top-left), `DX` (`0x184F` bottom-right / `0x0000` cursor).
* **Saved:** `AX`, `BX`, `CX`, `DX`.

#### `print.nl`
* **Does:** Prints CR (`13`) and LF (`10`) via BIOS teletype (`int 0x10`, `AH = 0x0E`).
* **Registers used:** `AX` (`AH = 0x0E` teletype, `AL` character `13` then `10`), `BX` (`BH = 0x00` page).
* **Saved:** `AX`, `BX`.

#### `print.cstr`
* **Does:** Prints a null-terminated string from `[SI]` using BIOS teletype (`int 0x10`, `AH = 0x0E`).
* **Registers used:** `SI` (string pointer via `lodsb`), `AX` (`AL` character, `AH = 0x0E` teletype), `BX` (`BH = 0x00` page).
* **Saved:** `AX`, `BX`, `SI`.

#### `print.cstr.color`
* **Does:** Prints a null-terminated string from `[SI]` with color attribute `BL` (`AH = 0x09`) and updates cursor (`AH = 0x03` / `AH = 0x02`).
* **Registers used:** `SI` (string pointer via `lodsb`), `BL` (color attribute), `BH` (`0x00` page), `AX` (`AL` character, `AH` BIOS subfunction), `CX` (`1` repeat count), `DX` (`DH` row, `DL` column).
* **Saved:** `AX`, `BX`, `CX`, `DX`, `SI`.

#### `scan.read_key`
* **Does:** Waits for a key press via `int 0x16` (`AH = 0x00`).
* **Registers used:** `AX` (`AH = 0x00` read; returns `AL` ASCII and `AH` scan code), `BX`, `CX`, `DX` (saved/restored).
* **Saved:** `BX`, `CX`, `DX`.

#### `scan.poll_key`
* **Does:** Checks if a key is ready without blocking via `int 0x16` (`AH = 0x01`), setting `ZF = 0` if ready or `ZF = 1` if empty.
* **Registers used:** `AX` (`AH = 0x01` poll; `AL`/`AH` hold key if ready), flags (`ZF`).
* **Saved:** None.

#### `scan.read_line`
* **Does:** Reads up to `CX` printable characters (`0x20`–`0x7E`) into `[DI]`, handles backspace (`0x08`), ends on Enter (`0x0D`) or `BX == CX`, null-terminates, and prints CR+LF.
* **Registers used:** `DI` (buffer pointer), `CX` (max length), `BX` (index/length; `BH = 0x00` page), `AX` (`AH` BIOS call, `AL` character), `DX` (BIOS calls).
* **Saved:** `AX`, `BX`, `CX`, `DX`, `DI` (plus temporary `BX` around BIOS calls).

#### `cstr.cmp`
* **Does:** Compares null-terminated strings at `[SI]` and `[DI]` byte-by-byte, setting `CF = 1` if equal or `CF = 0` if different.
* **Registers used:** `SI` (first string pointer), `DI` (second string pointer), `AL` (current character), flags (`CF`).
* **Saved:** `AX`, `SI`, `DI`.



### Hardware (`hardware/`)
#### `hardware.shutdown`
* **Does:** Runs BIOS APM power-off (`int 0x15`, `AX = 0x5300` / `0x5301` / `0x5308` / `0x5307`) or jumps to `hardware.halt_cpu` on carry/fallback.
* **Registers used:** `AX` (APM function codes), `BX` (`0x0000` check/connect, `0x0001` all devices), `CX` (`0x0001` enable, `0x0003` off), flags (`CF`).
* **Saved:** None.

#### `hardware.halt_cpu`
* **Does:** Disables interrupts and halts the CPU in an infinite loop.
* **Registers used:** Flags (`CLI` clears `IF`).
* **Saved:** None.

