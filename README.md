# Open Barnyard

Native PC recompilation project for **Nickelodeon Barnyard** (PS2, SLUS-21277, USA).

This project uses [PS2Recomp](https://github.com/ran-j/PS2Recomp) to statically recompile the PS2 ELF into C++ and link it with the PS2Recomp runtime.

## Status
- Version: 0.0.1
- Status: Exploring / In progress

## Tools
- PS2Recomp 0.4
- Ghidra 12.2 + EmotionEngine Reloaded
- Visual Studio 2022 Build Tools
- CMake 3.20+

## Build
1. Configure:
   ```
   cmake -S . -B build_game -G "Visual Studio 17 2022" -A x64
   ```
2. Build:
   ```
   cmake --build build_game --config Release
   ```

## Notes
- Game files (ISO/ELF/IRX) are not included in this repository.
- This project is for personal use of a legally owned copy.
