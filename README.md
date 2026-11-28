```bash
cmake -S . -B build/ -G Ninja && cmake --build build/ && qemu-system-x86_64 -drive format=raw,file=build/os/os.img
```
