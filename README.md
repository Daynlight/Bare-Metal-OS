<div align=center>

# Bare Metal OS 

</div>



## About



## TOC
<!-- vim-markdown-toc GFM -->

* [Compile and Run](#compile-and-run)
* [Architecture](#architecture)

<!-- vim-markdown-toc -->



## Compile and Run
```bash
cmake -S . -B build/ -G Ninja && cmake --build build/ && qemu-system-x86_64 -drive format=raw,file=build/os/os.img
```
```bash
cmake -S . -B build/ -G Ninja && cmake --build build/ && qemu-system-x86_64 -drive format=raw,file=build/os/os.img -monitor unix:qemu-monitor-socket,server,nowait
``
```bash
socat -,echo=0,icanon=0 unix-connect:qemu-monitor-socket
```
```bash
xp /32xb 0x00010000
```

```bash
cmake -S . -B build/ -G Ninja && cmake --build build/ && qemu-system-x86_64 -drive format=raw,file=build/os/os.tests.img -monitor unix:qemu-monitor-socket,server,nowait
```



## Architecture
[Bare Metal OS Architecture](docs/ARCHITECTURE.md)

