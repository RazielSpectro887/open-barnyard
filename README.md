# Open Barnyard

Native PC recompilation of **Nickelodeon Barnyard** (PS2, SLUS-21277, USA).

This project uses [PS2Recomp](https://github.com/ran-j/PS2Recomp) to statically recompile the PS2 ELF into C++ and run it with the PS2Recomp runtime.

## What is provided
- Recompiled code and build setup.
- **Not included:** game files (ISO/ELF/IRX). You must own the original game.

## Requirements
- Windows 10/11
- Visual Studio 2022 Build Tools (C++)
- CMake 3.20+
- PS2Recomp 0.4 (included as source in `PS2Recomp/`)

## Build
```
cmake -S . -B build_game -G "Visual Studio 17 2022" -A x64
cmake --build build_game --config Release
```

## License
GPL-3.0 (compatible with PS2Recomp).
