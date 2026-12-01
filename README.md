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



## Architecture
[Bare Metal OS Architecture](docs/ARCHITECTURE.md)

