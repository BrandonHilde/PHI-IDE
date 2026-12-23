# PHI-IDE

An editor for the [PHI language](https://github.com/BrandonHilde/PHI) that builds and runs what's
written in it: boot disks and kernels in QEMU, and programs for macOS, Linux and Windows. It's
written in PHI itself, with SDL3 for its window.

![PHI-IDE with the game in code/hello.phi open](assets/screenshot.png)

- The folder's files on the left, the open ones in tabs, and what a program writes underneath,
  where it can be answered (`ask`) and its mistakes clicked to go to them.
- What's wrong is underlined as you type and said on the bottom line, where a name is declared is a
  key away, and so is what could be written next: `phi lsp` says all of that, so it's always what
  the compiler itself would say.
- PHI and assembly in colour, lines that go in and out by themselves, find, undo without an end,
  and nothing unsaved lost without being asked about.

## Building it

You need PHI 1.5 (`phi` in your `PATH`, or named by `PHI_EXE`), git, and SDL3. A release of PHI
has SDL3 for macOS and Windows with it. PHI from its source gets it with `python3 vendor/fetch.py
sdl3` in PHI's folder (on a Mac, `brew install sdl3` does too). On Linux it's your distribution's
package (`libsdl3-0`, or the like).

Then `./build.sh` (`build` on Windows) makes `build/phi-ide/phi-ide`, `./build.sh run` starts it
too, and `./build.sh app` makes a Mac app. The first time, the
[PHI Code Library](https://github.com/BrandonHilde/PHI-Code-Library) is cloned into `.deps`, unless
it's beside this folder already or `PHI_CODE_LIBRARY` says where it is.

To run boot disks and kernels, `qemu-system-i386` has to be installed; a `.asm` file is put together
by [PHI Assembler](https://github.com/BrandonHilde/PHI-Assembler) or NASM, whichever there is.

## Using it

`phi-ide` opens what was open last time, and `phi-ide FOLDER` or `phi-ide FILE...` those. `code` has
some examples: `hello.phi` is a game (W, S, O and L move the bats).

The list at the top right says what a program is built for. A boot disk or a kernel always runs in
QEMU, whatever it says; a program for another system is built and not run, and a library is checked.

| Key (Cmd on a Mac, Ctrl elsewhere) | |
|---|---|
| F5, Ctrl+R | save, build and run |
| Shift+F5, Ctrl+. | stop it (QEMU too) |
| Ctrl+B | save and build |
| F8 | the next mistake |
| F12 | where the name at the caret is declared |
| Alt+Left (Cmd+Alt+Left on a Mac) | back to where F12 was pressed |
| Ctrl+Space, or a `.` | what could be written next |
| Ctrl+Shift+I | lay the file out as `phi fmt` does |
| Ctrl+F, F3, Shift+F3 | find, the next, the one before |
| Ctrl+G | go to a line |
| Ctrl+/ | make lines comments, or not |
| Tab, Shift+Tab | lines further in, or out |
| Ctrl+N, Ctrl+O, Ctrl+Shift+O | a new file, open a file, open a folder |
| Ctrl+S, Ctrl+Shift+S, Ctrl+W | save, save as, close |
| Ctrl+Tab | the next tab |
| Ctrl+Plus, Ctrl+Minus, Ctrl+0 | bigger letters, smaller, as they were |

If the bottom right says that phi isn't found, click it to say where it is.

## How it's made

| | |
|---|---|
| `src/phi-ide.phi` | the start, and the loop that takes SDL's events |
| `src/ide/shell.phi` | the window: where everything is, and what keys and the mouse do |
| `src/ide/editor.phi` | text shown, scrolled and typed in |
| `src/ide/docs.phi` | the open files |
| `src/ide/syntax.phi` | what each letter is, for its colour |
| `src/ide/tree.phi` | the folder's files |
| `src/ide/runs.phi` | `phi`, assemblers and QEMU started, and their output |
| `src/ide/server.phi` | the talk with `phi lsp` |
| `src/ide/gfx.phi` | letters, icons and boxes drawn |
| `src/ide/settings.phi` | what's kept from one time to the next |
| `src/ide/script.phi` | the window used by a script, for the tests |

`./build.sh test` runs the tests: each file in `tests/cases` says what's in a folder, what's typed
and clicked, and what should be there then. No window is shown.

## Licence

GPL-3.0 (`LICENSE`). `NOTICE` names what's in the program that others made.

The first PHI-IDE (2024-2025) was made with Godot and C#; it's in this repository's history.
