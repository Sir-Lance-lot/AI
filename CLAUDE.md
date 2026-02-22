# CLAUDE.md

## Repository Overview

This is the **Sir-Lance-lot/AI** repository — a collection of AI tool launcher scripts for Windows. The repo provides batch file wrappers that invoke AI CLI tools through WSL (Windows Subsystem for Linux).

## Codebase Structure

```
AI/
├── CLAUDE.md        # This file — project guide for AI assistants
└── Gemini.bat       # Windows batch launcher for the Gemini CLI via WSL
```

## Key Files

### `Gemini.bat`
A Windows batch script that:
1. Launches WSL (Ubuntu distribution) from `C:\Program Files\WSL\wsl.exe`
2. Sources nvm and activates the default Node.js version
3. Runs the `gemini` CLI tool, forwarding all command-line arguments (`%*`)
4. Falls back to an interactive bash shell after the command completes
5. Displays an error message if WSL fails to start

## Development Conventions

- **Platform**: Windows batch files (`.bat`) that bridge to WSL/Linux
- **Runtime dependencies**: WSL with Ubuntu, nvm, Node.js (for the Gemini CLI)
- **No build system or package manager** — scripts are standalone
- **Single branch workflow**: Development happens on `master`

## How to Add a New AI Tool Launcher

Follow the pattern established by `Gemini.bat`:

1. Create a new `.bat` file named after the AI tool (e.g., `Claude.bat`)
2. Use `@echo off` to suppress command echo
3. Invoke WSL with the appropriate CLI command
4. Forward arguments with `%*`
5. Include error handling for WSL launch failures

## Notes for AI Assistants

- This is a very small, early-stage repository with a single file and one commit
- There are no tests, linters, CI pipelines, or build steps
- Changes should keep batch files simple and self-contained
- Preserve the existing error-handling pattern when adding new launchers
- The target environment is Windows with WSL (Ubuntu) installed
