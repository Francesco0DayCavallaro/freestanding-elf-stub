# Freestanding ELF Stub

Minimal freestanding ELF template for Linux (x86-64, AArch64) using LLVM/Clang.

## Requirements

- clang (LLVM)
- ld.lld
- readelf
- objdump

## Build

```bash
make            # builds both x86_64 and aarch64
make x86_64     # builds x86_64 only
make aarch64    # builds aarch64 only
make clean      # removes build artifacts
```

Output:
- `build/x86_64/freestanding.elf`
- `build/aarch64/freestanding.elf`

## Inspect

```bash
make inspect-x86_64
make inspect-aarch64
```

Shows program headers (`readelf -l`) and disassembly (`objdump -d`).

## Section Layout

| Section | Contents |
|---------|----------|
| `.text` | Entry point `_start`, syscall wrappers, `main` |
| `.rodata` | Read-only data (merged with `.text`) |
| `.data` | Initialized writable data |
| `.bss` | Zero-initialized data |

Discarded: `.comment`, `.note*`, `.eh_frame*`

## Architecture Details

### x86-64
- Syscall ABI: `rax` = number, `rdi/rsi/rdx/r10/r8/r9` = args
- `write` = 1, `exit` = 60, `mmap` = 9

### AArch64
- Syscall ABI: `x8` = number, `x0-x5` = args
- `write` = 64, `exit` = 93, `mmap` = 222

## License

MIT