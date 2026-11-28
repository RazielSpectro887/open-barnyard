# Open Barnyard

Native PC recompilation of **Nickelodeon Barnyard** (PS2, SLUS-21277, USA).

This project uses [PS2Recomp](https://github.com/ran-j/PS2Recomp) to statically recompile the PS2 ELF into C++ and run it with the PS2Recomp runtime.

## Important
**No game files are included or distributed.** This repository provides only the recompiler/installer. You must own the original game and provide the game files yourself.

## Requirements
- Windows 10/11
- Visual Studio 2022 Build Tools (C++)
- CMake 3.20+
- PS2Recomp 0.4 (included as source in `PS2Recomp/`)

## Regenerating the function map
Extract `SLUS_212.77` from your own copy of the game, then run:

```
set GHIDRA_HOME=C:\path\to\ghidra
run_ghidra.bat "C:\path\to\your\SLUS_212.77"
```

This writes `config.toml` and `functions.csv` to the project root.

## Build
```
cmake -S . -B build_game -G "Visual Studio 17 2022" -A x64
cmake --build build_game --config Release
```

## License
GPL-3.0 (compatible with PS2Recomp).
