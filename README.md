# Ollama Claude Launcher

An Antigravity-inspired visual chat workspace for **Claude Code CLI + Ollama** (cloud and local models) inside Visual Studio Code — cross-platform for **Windows, macOS, and Linux**.

![Ollama Claude Launcher in VS Code](screenshot.png)

## Features

- **Collapsible Projects & Conversations Sidebar (`◧`)**:
  - Open existing folders or create new project folders (`+`).
  - Browse past Claude Code sessions stored in `~/.claude/projects/`, grouped by project with relative timestamps (`1m`, `2h`, `3d`) and `Show more…` pagination.
  - Replay full conversation history visually in a tab and continue seamlessly with `claude -p --resume`.
- **Automatic AI Conversation Titles**:
  - Generates concise 3–5 word topic titles via your local Ollama server (skipping trivial greetings like `"Hi"` / `"OK"`), cached locally across reloads.
  - Works in the background for new turns and visible older sessions.
- **Multi-Tab Concurrent Chats**:
  - Open multiple independent tabs (`+`) and run parallel Claude Code sessions simultaneously across different projects or models.
- **Unified Composer Card**:
  - Switch active project, tool permission mode (`Auto-approve edits`, `Default permissions`, `Plan only`), and Ollama model right from the composer.
  - Live context fill and cumulative token pill (`Ctx % · In / Out`).
  - Clean text **`Send`** / **`Stop`** controls.
  - `/` slash-skill autocomplete for workspace and user Claude skills.
- **Readable Markdown & Collapsed Activity Drawer**:
  - Renders tables, ordered/unordered lists, callouts, syntax-fenced code blocks with one-click **Copy**, and clickable `.md` file links (opening rendered Markdown preview).
  - Tool calls, file edits, and model thinking are tucked into a collapsible **Steps** drawer (`✓ N tool steps · thinking`) that stays collapsed by default.
- **Colorblind-Safe Palettes & Typography (`⚙ Settings`)**:
  - Live switcher between **Okabe-Ito** (default), **Tol Vibrant**, and **High Contrast** categorical palettes on a neutral dark canvas.
  - Selectable UI & prose font (**Inter**, **VS Code UI**, **VS Code Editor**) with `A-` / `A+` font-size scaling (`12px–20px`).
- **Inline Model & Server Configurator (`⚙ Settings`)**:
  - Configure Ollama Server URL (defaults to `http://localhost:11434`).
  - Add/remove pinned `:cloud` models and toggle local Ollama models in the selector.
  - Optional dedicated **Auto-Title Model** override.
- **Keep Awake While Working**:
  - Prevents idle system sleep while Claude Code is actively generating (`systemd-inhibit` on Linux, `caffeinate -i` on macOS; configurable in VS Code Settings).
- **Raw Terminal Fallback (`>_`)**:
  - Launch the native Claude Code TUI in a VS Code terminal tab whenever needed.

---

## Prerequisites (Windows, macOS, Linux)

Before installing the extension, make sure you have:

1. **Visual Studio Code** `1.85` or newer.
2. **Ollama** installed and running (`http://localhost:11434` by default):
   - Download from [ollama.com](https://ollama.com).
   - For `:cloud` models (e.g. `glm-5.3:cloud`, `deepseek-v4-pro:cloud`), run `ollama signin` once in your terminal.
   - For local models, pull at least one model (e.g. `ollama pull qwen2.5-coder:7b`) and enable **Show local Ollama models in selector** under **⚙ Settings**.
3. **Claude Code CLI** installed and available on your `PATH`:
   - Verify in a terminal with:
     ```bash
     claude --version
     ```

---

## Installation

VS Code extensions are distributed as **`.vsix`** installer packages (`ollama-claude-launcher-3.1.2.vsix`). Choose any of the three methods below:

### Option 1: Install from VS Code UI (Recommended)
1. Open VS Code.
2. Open the **Extensions** view (`Ctrl+Shift+X` on Windows/Linux, `Cmd+Shift+X` on macOS).
3. Click the **`...`** (*Views and More Actions*) button in the top-right corner of the Extensions panel.
4. Choose **Install from VSIX…**.
5. Select `ollama-claude-launcher-3.1.2.vsix`.
6. Reload VS Code (`Ctrl+Shift+P` / `Cmd+Shift+P` → `Developer: Reload Window`).

### Option 2: One-Click Installer Script
- **macOS / Linux**:
  ```bash
  ./install.sh
  ```
- **Windows**:
  Double-click `install.bat` (or run `install.bat` in Command Prompt / PowerShell).

### Option 3: Command Line (`code` CLI)
```bash
code --install-extension ollama-claude-launcher-3.1.2.vsix --force
```

---

## Quick Start

1. Click the **Ollama Claude** icon in the VS Code Activity Bar (left edge).
2. Check the status dot next to **Ollama Claude** (green = Ollama online).
3. Click **`+`** next to **Projects** to add an existing folder or create a new project folder.
4. Pick a model at the bottom-left of the composer, type your prompt, and click **Send** (or press `Enter`; `Shift+Enter` inserts a new line).
5. Click **⚙ Settings** at the bottom-left to customize your Ollama URL, pinned cloud models, local models, color palette, or font.

---

## Extension Settings

All settings can be configured in VS Code (`Settings` → search `ollamaClaude`) or directly from the in-panel **⚙ Settings** modal:

| Setting | Default | Description |
| :--- | :--- | :--- |
| `ollamaClaude.ollamaUrl` | `http://localhost:11434` | Base URL of your Ollama server. |
| `ollamaClaude.pinnedCloudModels` | `deepseek-v4-pro:cloud`, `glm-5.3:cloud`, `glm-5.3-flash:cloud` | Cloud models always shown in the model selector. |
| `ollamaClaude.titleModel` | `""` (active model) | Optional Ollama model used for 3–5 word auto-titling. |
| `ollamaClaude.claudeCommand` | `claude` | Claude Code CLI binary name or full path. |
| `ollamaClaude.ollamaCommand` | `ollama` | Ollama binary name or full path (used by terminal fallback). |
| `ollamaClaude.starterPrompts` | `Explain this workspace`, `Review recent git changes` | Quick-start prompt chips shown in empty tabs. |
| `ollamaClaude.keepAwakeWhileWorking` | `whenPluggedIn` | Prevents idle sleep during active turns (`whenPluggedIn`, `always`, `never`). |
| `ollamaClaude.useFlatpakHostSpawn` | `auto` | Wraps commands with `flatpak-spawn --host` when VS Code runs inside Flatpak on Linux. |
| `ollamaClaude.terminalLocation` | `editor` | Where to open the raw terminal fallback (`editor` or `panel`). |

---

## Troubleshooting

- **Red status dot (Ollama offline)**: Start Ollama (`ollama serve` or launch the Ollama desktop app) and verify `http://localhost:11434` is reachable, or update the URL in **⚙ Settings**.
- **`claude: command not found`**: Ensure Claude Code CLI is installed and its folder is on your system `PATH`, or set the full path in `ollamaClaude.claudeCommand`.
- **Flatpak VS Code on Linux**: Leave `ollamaClaude.useFlatpakHostSpawn` set to `auto` so the extension automatically bridges to your host `claude` and `ollama` binaries.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.
