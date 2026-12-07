# COA MASM x86 Starter — Student Quick Start

Version 1.0 | Stage 4A | Windows, Microsoft MASM, Irvine32

**Release status: source package prepared; instructor Windows validation required before classroom distribution.** This template is not a solution to any of the ten assessed assignments. The example adds two small constants solely to check the environment.

## 1. Prerequisites

- Windows on an x86-compatible machine (a 64-bit Windows PC running Win32 programs is suitable).
- Visual Studio 2022 with **Desktop development with C++**, MSVC v143 x86/x64 tools, and a Windows 10 or 11 SDK. The project is pinned to v143 and SDK selector `10.0`. Visual Studio 2026 users should install the compatible v143 tools where available or retarget the project to an installed toolset and repeat instructor validation.
- Irvine32 files obtained from the textbook author's official setup page: https://asmirvine.com/gettingStartedVS2022/ (2026 guide: https://asmirvine.com/gettingStartedVS2026/). Download the author's Irvine.zip and extract the entire distribution to `C:\Irvine` unless the instructor supplies another location. Do not use Irvine64.lib.

The starter does not redistribute third-party binaries or includes. Confirm that `Irvine32.inc`, `SmallWin.inc`, `VirtualKeys.inc`, and `Irvine32.lib` exist directly in your chosen folder. The linker also needs x86 kernel32.lib and user32.lib (provided by the SDK or official Irvine distribution).

## 2. Set the library path

Default: `C:\Irvine`. If another directory is used, copy `Irvine.local.props.example` to `Irvine.local.props` in the starter directory and change the `IrvineDir` value to the actual absolute folder. Use XML escaping (e.g. `&amp;` for `&`). Spaces in paths are supported by the project configuration; do not add quotation marks inside the XML value. Reopen the solution or reload the project after changes.

An instructor may alternatively set the MSBuild property `/p:IrvineDir=...` for a command-line build; this overrides the local property file. Do not distribute personal absolute path files to other students. The common `COA.Build.props` and `COA.Build.targets` must remain alongside `COAOutput.inc`.

## 3. First build and run

1. Extract the complete starter directory to a writable local folder. Do not open it from inside the ZIP.
2. Open `COA_MASM_Starter.sln` in Visual Studio. Select `Debug` and `x86` in the solution toolbar (the project platform is `Win32`).
3. Open `Main.asm`. Build > Rebuild Solution. Inspect the **Output** pane (Build), not just the Error List. The assembler and linker should complete without errors. The resulting EXE should be `bin\Win32\Debug\COA_MASM_Starter.exe`.
4. Press Ctrl+F5 (Start Without Debugging) or run the executable from a real Windows terminal. Expected console output (trailing whitespace is immaterial):

```text
COA MASM x86 starter
Status: Environment ready
Check value: 12
```

5. In `Main.asm`, set a breakpoint on the `nop` at `resultsReady`. Start with F5. Inspect EAX and `checkValue`: both equal 12 (`0000000Ch`). View the four bytes at `checkValue` in Memory: `0C 00 00 00`.
6. Continue execution. If the unchanged starter fails, contact the instructor; do not change the core assignment to work around the environment.

## 4. Develop your assigned project

Work in a copy of this directory. Replace the sample `.data` declarations and computational instructions with those required by your assigned specification. Keep the includes, `main PROC`, `resultsReady` checkpoint, output stage, `exit`, `main ENDP` and `END main`. Only one assembly source containing `main` should be built in the project. Use a fixed positive ECX count, correct source and destination strides, initialized accumulators, and appropriately extended operands. Store all required results before `resultsReady`. Do not modify the instructor-supplied output helper or use its internal advanced instructions in the student computational logic.

The approved contract remains exactly the Stage 2 specification: 2 students, 4–6 combined person-hours, 7 days, 8 public tests per project, predefined inputs and named output variables. The project instructions and rubric are authoritative; this template supplies infrastructure only. P03: if using LENGTHOF, use the corrected single labelled 16-byte declaration documented in Stage 3; the input contract is unchanged.

## 5. Output helper interface

Include `Irvine32.inc` first, then `COAOutput.inc`. Invoke a macro only after completing the calculations:

```asm
; Existing named variables and labels in .data:
; resultLabel BYTE "Result: ",0
; result SDWORD -25
COA_PrintArray resultLabel,result,1,TYPE result,1,0
; A named zero-terminated text string and label:
; COA_PrintText statusLabel,statusText
```

`COA_PrintArray labelVar, arr, nItems, elemBytes, signedMode, hexMode`

| Data/display | elemBytes | signedMode | hexMode |
|---|---:|---:|---:|
| SBYTE signed decimal | 1 | 1 | 0 |
| BYTE unsigned decimal | 1 | 0 | 0 |
| SWORD signed decimal | 2 | 1 | 0 |
| WORD unsigned decimal | 2 | 0 | 0 |
| SDWORD signed decimal | 4 | 1 | 0 |
| DWORD unsigned decimal | 4 | 0 | 0 |
| BYTE hexadecimal | 1 | 0 | 1 |
| WORD hexadecimal | 2 | 0 | 1 |
| DWORD hexadecimal | 4 | 0 | 1 |

`labelVar` and `arr` are named memory symbols, not registers or address expressions. `nItems` and `elemBytes` must be assembly-time constants (e.g. `LENGTHOF arr` and `TYPE arr`). The count must be positive and must not exceed the actual allocated array length. Use 1 for a scalar. Hexadecimal mode zero-extends BYTE/WORD values and uses eight-digit `WriteHex`; leading zeros are acceptable. Signed decimal may have a leading plus. Numeric values are separated by spaces, including a trailing space. Each invocation ends with a newline.

`COA_PrintText labelVar,stringVar` prints two named NUL-terminated strings followed by a newline. The label must include any required separator. It does not add quotes or trim spaces.

The helpers are designed to preserve EAX, EBX, ECX, EDX, ESI, EDI, EBP and balanced ESP; they do **not** promise to preserve EFLAGS. Never call output between a flag-producing operation and LAHF. Do not pass an empty numeric array or an invalid pointer. The macro guards reject invalid constant modes and zero/negative count, but do not validate buffer lengths or string termination.

## 6. Debugging and public tests

- F9 sets/removes a breakpoint; F5 runs to the next breakpoint; F10 steps over; use Disassembly to step instructions if source stepping groups macro expansion.
- In break mode use Debug > Windows > Registers, Memory, Watch or Disassembly. Inspect flags in the Registers window where available. Memory view can be set to byte format. For symbols not accepted by Watch, use the address in a register or symbol address from Disassembly.
- At `resultsReady`, inspect the specified result variables before any console calls. For P07 inspect OF immediately after ADD, and capture LAHF before subsequent flag-changing instructions.
- Run all eight public cases independently by changing only input declarations/constants, rebuilding, executing and checking the expected console and memory values. Restore T01 before submission.
- Submit the Visual Studio source/project files, helper and shared build configuration, README/test report and required evidence as specified in Stage 2. Do not include `bin`, `obj`, `.vs` caches or personal path files.

## 7. Quick troubleshooting

| Symptom | Check |
|---|---|
| Missing MASM customization or ml.exe | Install C++ desktop workload and x86/x64 tools. |
| Missing Irvine32.inc or SmallWin.inc | Correct IrvineDir; extract entire official archive. |
| LNK1104 Irvine32.lib | Correct Additional Library Directories and check the x86 library file. |
| LNK1112 machine type mismatch | Select x86 solution / Win32 project; never use Irvine64 or ml64. |
| LNK2026 SafeSEH incompatibility | Provided configuration sets SafeSEH off for this legacy x86 library; report persistent failures. |
| Unresolved entry point or duplicate main | Keep one `main PROC` and `END main`; do not add a C++ source or another entry point. |
| Incorrect negative values | Check MOVSX vs MOVZX and operand width. |
| Loop hangs | Check positive ECX initialization and preservation. |
| Incorrect display only | Check helper count, element size, signed and hex modes. |

Do not disable antivirus or modify system security settings to fix a build. Ask the lab administrator if local policy blocks the executable.
