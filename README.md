# CodeBlocks_Config

Portable Code::Blocks 25.03 configuration tailored for **Competitive Programming** and **CLion-style coding workflow** (formatting, auto-suggestions, live templates, and shortcuts).

## What's Included

- **System / Default Theme + Saved Darcula Option**: Uses the native system `default` theme (with `Darcula` saved under **Settings → Editor → Syntax highlighting** if you ever want dark mode).
- **Font & Editor**: `JetBrains Mono` 11 pt (Windows), visible Line caret (`STYLE=1`, width `2`), 4-space indentation (`USE_TAB=0`), smart indent, brace completion, indent guides, and occurrence highlighting.
- **CLion-style Formatting + Format on Save (`Ctrl + S`)**:
  - `startup.script` adds **File → Format and Save** (`Ctrl + S`): collapses accidental extra inline spaces (e.g., `int i =   1;` → `int i = 1;`) outside strings/comments, runs **AStyle** (Java style, 4 spaces, 1 space around binary operators, unpad parentheses, comma/header padding, `int *p` / `int &x`), and saves.
  - `Ctrl + Alt + S` saves without formatting; `Ctrl + Alt + L` formats without saving.
- **Autosave**: Saves source files every `1` minute and projects/workspace every `5` minutes (direct save to original file).
- **Auto Suggestions**: `CodeCompletion` enabled, auto-launch after `2` characters, case-insensitive, `150` ms delay (`Ctrl + Space` manually).
- **Competitive Programming Compiler Flags**: `-std=c++17 -O2 -Wall -Wextra -DLOCAL` and `-Wl,--stack,268435456` (Windows 256 MB stack).

## Competitive Programming Snippets (`Ctrl + J`)

Type the abbreviation in a `.cpp` file and press **`Ctrl + J`** (`Edit → Auto-complete`):

| Abbreviation | Expansion |
| :--- | :--- |
| `cp` | Standard beginner template (`#include <bits/stdc++.h>`, `solve()`, fast I/O, `t` loop) |
| `acp` | Advanced template (type aliases, `all`/`sz`/`pb`/`eb`, variadic `dbg(...)` under `#ifdef LOCAL`, `INF`, `MOD`) |
| `cp1` | Single-testcase CP template |
| `fastio` | `ios::sync_with_stdio(false); cin.tie(nullptr);` |
| `fori` / `forj` | `for (int i = 0; i < ...; ++i)` / `for (int j = 0; j < ...; ++j)` |
| `all` | `.begin(), .end()` |
| `pb` | `push_back(...);` |
| `vi` / `vll` / `pii` | `vector<int>` / `vector<long long>` / `pair<int, int>` |
| `yesno` | `cout << (... ? "YES" : "NO") << '\x0a';` |
| `dbg` | `cerr << #... << " = " << (...) << endl;` |

## Essential Code::Blocks Shortcuts

### Build & Run (Competitive Programming)
| Action | Shortcut |
| :--- | :--- |
| **Build and run** | `F9` |
| Build current project | `Ctrl + F9` |
| Run only (without rebuilding) | `Ctrl + F10` |
| Compile current file only | `Ctrl + Shift + F9` |
| Rebuild current project | `Ctrl + F11` |
| Next / Previous compilation error | `Alt + F2` / `Alt + F1` |

### Writing & Editing Code
| Action | Shortcut |
| :--- | :--- |
| **Format (collapse extra spaces + AStyle) and Save** | `Ctrl + S` |
| Save file without formatting | `Ctrl + Alt + S` |
| Format active file with AStyle (no save) | `Ctrl + Alt + L` |
| **Expand CP abbreviation / snippet** (`cp`, `acp`, `fori`, etc.) | `Ctrl + J` |
| **Trigger code completion** | `Ctrl + Space` |
| Show call tip / tooltip | `Ctrl + Shift + Space` / `Alt + Shift + Space` |
| **Comment / Uncomment selection** | `Ctrl + Shift + C` / `Ctrl + Shift + X` |
| Move line(s) up / down | `Alt + Up` / `Alt + Down` |
| Insert new line below (from anywhere on line) | `Shift + Enter` |
| Jump to end of current line | `Ctrl + Enter` |
| Select next occurrence (multi-cursor edit) | `Ctrl + E` |
| Skip occurrence and select next | `Ctrl + Shift + E` |
| Undo / Redo | `Ctrl + Z` / `Ctrl + Shift + Z` |
| Toggle current fold / all folds | `F12` / `Shift + F12` |

### Navigation & Search
| Action | Shortcut |
| :--- | :--- |
| Go to line | `Ctrl + G` |
| Go to matching brace | `Ctrl + Shift + B` |
| Find / Replace in file | `Ctrl + F` / `Ctrl + R` |
| Find next / previous | `F3` / `Shift + F3` |
| Incremental search | `Ctrl + I` |
| Find / Replace in files | `Ctrl + Shift + F` / `Ctrl + Shift + R` |
| Go to file / function | `Alt + G` / `Ctrl + Shift + G` |
| Go to declaration / implementation / references | `Ctrl + Shift + .` / `Ctrl + .` / `Alt + .` |
| Next / Previous function | `Ctrl + PageDown` / `Ctrl + PageUp` |
| Browse back / forward | `Alt + Left` / `Alt + Right` |
| Toggle / Next / Previous bookmark | `Ctrl + B` / `Alt + PageDown` / `Alt + PageUp` |
| Swap `.h` / `.cpp` | `F11` |

### Files, Views & Debugging
| Action | Shortcut |
| :--- | :--- |
| New empty file / Open / Save everything | `Ctrl + Shift + N` / `Ctrl + O` / `Ctrl + Shift + S` |
| Close file / Close all / Reopen last closed tab | `Ctrl + W` / `Ctrl + Shift + W` / `Ctrl + Shift + T` |
| Switch open editor tabs | `Ctrl + Tab` |
| Show/Hide **Logs** / **Management** panel | `F2` / `Shift + F2` |
| Full screen editor | `Shift + F11` |
| Toggle breakpoint | `F5` |
| Start/Continue debugger / Stop debugger | `F8` / `Shift + F8` |
| Next line / Step into / Step out / Run to cursor | `F7` / `Shift + F7` / `Ctrl + F7` / `F4` |

## Installation

> **Important:** Close Code::Blocks completely before running the installer.

### Windows
Double-click `install.bat` (or run from Command Prompt):
```bat
install.bat
```
It will:
1. Back up your existing `%APPDATA%\CodeBlocks` to `%APPDATA%\CodeBlocks_Backup_<timestamp>`.
2. Copy all config files and `share\codeblocks\scripts\startup.script` into `%APPDATA%\CodeBlocks`.

*(Install **JetBrains Mono** on a new Windows PC if not already installed.)*

### Linux
```bash
chmod +x install.sh
./install.sh
```
It will:
1. Back up your existing `~/.config/codeblocks` to `~/.config/codeblocks_backup_<timestamp>`.
2. Copy configs to `~/.config/codeblocks` and `startup.script` to `~/.local/share/codeblocks/scripts/`.
3. Switch the default compiler to system `gcc` and remove Windows-only MinGW paths/flags.

## Repository Layout
```
CodeBlocks_Config/
├── config/
│   ├── codesnippets.ini
│   ├── default.cbKeyBinder20.conf
│   ├── default.conf
│   ├── DragScroll.ini
│   ├── en_US_personaldictionary.dic
│   └── share/codeblocks/scripts/startup.script
├── CP_Template/
│   └── main.cpp
├── .gitattributes
├── .gitignore
├── install.bat
├── install.sh
└── README.md
```
