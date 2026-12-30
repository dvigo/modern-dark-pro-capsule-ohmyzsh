# 🎨 Modern Dark Pro Capsule — Zsh & Oh My Zsh Theme

[![CI](https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh/actions/workflows/ci.yml/badge.svg)](https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh/actions/workflows/ci.yml)
[![Live Playground](https://img.shields.io/badge/Live_Playground-Try_in_Browser-64b5f6?logo=googlechrome&logoColor=white)](https://dvigo.github.io/modern-dark-pro-capsule-ohmyzsh/)
[![Release](https://img.shields.io/github/v/release/dvigo/modern-dark-pro-capsule-ohmyzsh?color=64b5f6)](https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Zsh](https://img.shields.io/badge/Zsh-v5.8%2B-blue.svg?logo=zsh&logoColor=white)](https://www.zsh.org/)
[![Oh My Zsh](https://img.shields.io/badge/Oh_My_Zsh_%26_Pure_Zsh-Compatible-green.svg?logo=ohmyzsh&logoColor=white)](https://ohmyz.sh/)
[![i18n](https://img.shields.io/badge/Wizard_i18n-5_Languages-brightgreen.svg)](#-interactive-setup-wizard-wizardsh)
[![Performance](https://img.shields.io/badge/Performance-Zero_Subshells-purple.svg)](#-features)

A sleek, fast, dark-mode-optimized **Zsh** and **Oh My Zsh** theme featuring capsule/pill-shaped status segments, Git diff statistics, clickable OSC 8 hyperlinks, and a full-screen interactive setup wizard with live preview. Inspired by the [Modern Dark Pro](https://github.com/dvigo/modern-dark-pro) color palettes.

Works with **Oh My Zsh**, **Zinit**, **Antidote**, **Antigen**, **Zimfw**, **Sheldon**, or **standalone pure Zsh** — no Rust binary, Node runtime, or external prompt daemon required.

---

## 📸 Preview

![Capsule Theme Preview](preview.png)

> [!TIP]
> **Try before installing:** Customize palettes, capsule styles, layouts, and copy your ready-to-use `~/.zshrc` snippet in the **[Interactive Browser Playground →](https://dvigo.github.io/modern-dark-pro-capsule-ohmyzsh/)**

---

## ✨ Features

- **🎨 Three Color Modes**: Switch between **Night** (soft OLED pastel tones), **Monokai** (vibrant high-contrast classic), or **Custom** (per-segment 0–255 color codes with automatic capsule text contrast).
- **💊 Flexible Capsule Styles & Layouts**:
  - Container styles: Powerline **rounded** capsules (`solid` or `dark`), thin **brackets** (`[ pill ]`), or minimalist **none**.
  - Prompt layouts: **two-line**, **single-line**, or **classic** (`┌─` / `└─` connectors).
- **🎋 Rich Git Insights**:
  - Branch capsule with exact remote sync counts (`2`, `1`).
  - Live diff statistics capsule showing changed files, insertions, deletions, and untracked files (e.g., `5 • +97 -1`).
  - Active Git operation indicators: `REBASING 2/4`, `MERGING`, `CHERRY-PICKING`, `BISECTING`, and `REVERTING`.
- **🔗 Clickable Prompt Links (OSC 8)**:
  - `Cmd+Click` (macOS) or `Ctrl+Click` (Linux/Windows) the **directory capsule** to open it in Finder / File Explorer.
  - Click the **Git branch capsule** to open the current branch directly on GitHub, GitLab, or Bitbucket (auto-disabled over SSH).
- **🧰 Context-Aware Developer Runtimes & Cloud**: Automatically shows cached capsules only when relevant in your project:
  - **Python** (virtualenv / Conda), **Node.js**, **Go**, **Rust**, **Terraform** workspace, **Kubernetes** context, and **AWS** profile/region.
- **⏱️ Execution Timer & Right-Aligned Clock**: Displays elapsed duration for slow commands (e.g., ` 2.5s`, ` 1m 5.43s`) and a right-aligned system clock (`HH:MM:SS`) on line 1 or native Zsh `RPROMPT`.
- **🔒 Environment Safety Indicators**: Read-only directory lock (``), SSH session badge (` user@host`), background job counter (``), exit-code prompt feedback (`❯` green/red), and root/sudo indicator (`#`).
- **⚡ Zero-Subshell Rendering**: Built with pure Zsh parameter expansion, `REPLY` variable passing, and directory-change runtime caching to eliminate fork overhead.
- **🧙‍♂️ Full-Screen Setup Wizard**: Interactive single-screen TUI with **live prompt preview**, custom color editor, safe `~/.zshrc` backup, and **5-language auto-detection** (EN, ES, FR, DE, ZH).

---

## 💡 Why Modern Dark Pro Capsule?

| Highlight | Modern Dark Pro Capsule |
| :--- | :--- |
| **Runtime footprint** | Pure Zsh script — zero binaries to compile or update |
| **Prompt render latency** | **~0.34 ms** full `precmd` outside Git repos; **~0.4 ms** prompt rendering with zero subshell forks |
| **Git diff at a glance** | Built-in file count + `+insertions -deletions` pill & rebase/merge state |
| **Clickable terminal UX** | Native OSC 8 links on both path and remote Git branch |
| **Setup experience** | Full-screen live-preview wizard + [browser playground](https://dvigo.github.io/modern-dark-pro-capsule-ohmyzsh/) + custom 256-color editor in 5 languages |
| **Framework freedom** | Works natively with Oh My Zsh, Zinit, Antidote, Antigen, Zimfw, Sheldon, or pure Zsh |

---

## ⚡ Performance

All prompt formatting, width calculation, padding (`printf -v`), path truncation, OSC 8 URL encoding, Kubernetes context parsing, and virtualenv detection run natively in **pure Zsh** via `REPLY` variable passing and precomputed `precmd` variables — with **zero `$(...)` command substitutions inside `PROMPT`** and zero `stty` / `tput` / `grep` / `awk` / `basename` forks:

| Scenario | Measured Avg Latency (Apple Silicon, Zsh 5.9) |
| :--- | :--- |
| **Full `precmd` (non-Git directory)** | **0.34 ms** *(pure-Zsh `.git` ancestor guard skips spawning `git`)* |
| **Prompt assembly & padding (`_modern_dark_pro_setup_prompt`)** | **0.4–0.5 ms** |
| **Runtimes detection (Node / Go / Rust / Terraform)** | **Cached** — only refreshed when `$PWD` or `$PATH` changes |

---

## 📦 Installation

### Recommended Font (Optional)
For rounded Powerline pills (`` ``) and developer icons, install any [Nerd Font](https://www.nerdfonts.com/) and select it in your terminal preferences. On macOS with Homebrew:

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

> [!TIP]
> Don't want to install a Nerd Font? Set `MODERN_DARK_PRO_NERD_FONTS=false` (or toggle it in `./wizard.sh`) to use standard Unicode fallback icons automatically.

### Option 1: Oh My Zsh (Recommended — One-Liner + Wizard)
Requires [Oh My Zsh](https://ohmyz.sh/). Clone directly into your custom themes directory and launch the interactive setup wizard:

```bash
git clone --depth=1 https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/modern-dark-pro-capsule" && "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/modern-dark-pro-capsule/install.sh"
```

### Option 2: Zsh Plugin Managers (No Oh My Zsh Required)

<details>
<summary><strong>Zinit</strong></summary>

```zsh
zinit light dvigo/modern-dark-pro-capsule-ohmyzsh
```
</details>

<details>
<summary><strong>Antidote</strong></summary>

Add to `~/.zsh_plugins.txt`:
```text
dvigo/modern-dark-pro-capsule-ohmyzsh
```
</details>

<details>
<summary><strong>Antigen</strong></summary>

```zsh
antigen bundle dvigo/modern-dark-pro-capsule-ohmyzsh
```
</details>

<details>
<summary><strong>Zimfw</strong></summary>

Add to `~/.zimrc`:
```zsh
zmodule dvigo/modern-dark-pro-capsule-ohmyzsh
```
</details>

<details>
<summary><strong>Sheldon</strong></summary>

Add to `~/.config/sheldon/plugins.toml`:
```toml
[plugins.modern-dark-pro-capsule]
github = "dvigo/modern-dark-pro-capsule-ohmyzsh"
```
</details>

### Option 3: Standalone Pure Zsh

```bash
git clone --depth=1 https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh.git ~/.zsh/modern-dark-pro-capsule
echo 'source ~/.zsh/modern-dark-pro-capsule/modern-dark-pro-capsule.plugin.zsh' >> ~/.zshrc
exec zsh
```

### Updating
```bash
git -C "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/modern-dark-pro-capsule" pull
```

---

## 🧙‍♂️ Interactive Setup Wizard (`wizard.sh`)

The theme includes an interactive terminal setup tool: one full-screen menu with a **live preview** of your prompt, where you can jump to any setting in any order. It starts from your current `~/.zshrc` settings and detects your OS language automatically.

![Interactive Setup Wizard Demo](assets/wizard-demo.gif)

### Run Wizard Anytime:
```bash
"${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/modern-dark-pro-capsule/wizard.sh"
# Or from inside the cloned repo:
./wizard.sh            # Interactive full-screen wizard
./wizard.sh --preview  # Render live preview of your current ~/.zshrc config
./wizard.sh --dry-run  # Test the wizard and print config without editing ~/.zshrc
./wizard.sh --help     # Show all CLI flags and shortcuts
```

### Features:
- **🌐 5-Language Internationalization**: Auto-detects your system language or accepts explicit language overrides:
  - English: `./wizard.sh --lang=en`
  - Spanish: `./wizard.sh --lang=es`
  - French: `./wizard.sh --lang=fr`
  - German: `./wizard.sh --lang=de`
  - Chinese: `./wizard.sh --lang=zh`
- **📄 Single-Screen Menu**: Runs in the terminal's alternate screen, so it starts clean and restores your previous terminal content on exit.
- **👁️ Live Preview**: A mock of your prompt stays at the top and updates on every keypress as you change palettes, capsule styles, layout, or icons.
- **🛡️ Automated Safe Backup**: Automatically creates a timestamped backup of `~/.zshrc` before applying changes.
- **🔄 One-Click Instant Reload**: Offers to reload your terminal session (`exec zsh` / `source ~/.zshrc`) immediately upon saving.

### Keys

| Key | Action |
| :--- | :--- |
| `↑` / `↓` or `k` / `j` | Move between settings |
| `←` / `→` or `h` / `l` or `Space` / `Enter` | Change the selected value |
| `Enter` on *Edit colors* | Open the custom color editor |
| `s` | Save (shows a summary, asks before writing `~/.zshrc`, offers to reload) |
| `q` / `Esc` | Quit (asks to discard if you changed something) |
| `Ctrl-C` | Quit immediately |

### Custom Colors Editor

Pick **custom** as the color scheme, or press `Enter` on **Edit colors**, to choose each color yourself. The editor starts from the palette you were on (Night or Monokai), and the preview updates on every keypress.

| Key | Action |
| :--- | :--- |
| `↑` / `↓` or `k` / `j` | Select item (`connector`, `path`, `git branch`, `success`, `warning`, `error`, `exec time`, `text`) |
| `←` / `→` or `h` / `l` | Cycle the 16 ANSI colors |
| `[` / `]` | Step through all 256 xterm colors (`0–255`) |
| `p` | Cycle curated 256-color presets (**Night**, **Monokai**, **Dracula**, **Nord**, **Catppuccin**) |
| `a` | Type a 256-color code (`0–255`) |
| `r` / `c` | Reset item / reset all (to Night) |
| `Enter` / `q` / `Esc` | Done |

The wizard writes `MODERN_DARK_PRO_VARIANT="custom"` and one `MODERN_DARK_PRO_COLOR_<ITEM>="<0-255>"` per item. You can also set them by hand in `~/.zshrc`; invalid values fall back to the Night color, and solid round capsules automatically pick light or dark text for contrast.

Run `bash tests/check-colors.sh` to verify the wizard and theme stay in sync.

---

## ⚙️ Customization & Configuration

Export any of the variables below in your `~/.zshrc` **before** sourcing Oh My Zsh (`source $ZSH/oh-my-zsh.sh`) or the plugin file.

### 1. Theme Variant
Choose between the built-in color variants or your own custom 256-color palette:
```bash
# Options: "night" (default), "monokai", or "custom"
export MODERN_DARK_PRO_VARIANT="night"

# Optional per-item overrides when MODERN_DARK_PRO_VARIANT="custom" (0-255 codes):
# MODERN_DARK_PRO_COLOR_CONNECTOR, MODERN_DARK_PRO_COLOR_PATH,
# MODERN_DARK_PRO_COLOR_GIT_BRANCH, MODERN_DARK_PRO_COLOR_SUCCESS,
# MODERN_DARK_PRO_COLOR_WARNING, MODERN_DARK_PRO_COLOR_ERROR,
# MODERN_DARK_PRO_COLOR_EXEC_TIME, MODERN_DARK_PRO_COLOR_TEXT
```

### 2. Developer Icons (Nerd Fonts)
The theme defaults to `true` to display Nerd Font icons out of the box:
```bash
# Enable Nerd Fonts (default: true). Set to false for standard Unicode fallback.
export MODERN_DARK_PRO_NERD_FONTS=true
```

> [!NOTE]
> Nerd Font glyphs may render as empty boxes in your web browser if you do not have a Nerd Font configured for your browser. Refer to the [Visual Symbols Legend](#%EF%B8%8F-visual-symbols-legend) below to see how they look in a terminal.

| Indicator | Nerd Font Glyph | Unicode Fallback |
| :--- | :--- | :--- |
| **Directory** | Folder Outline (``) | `📁` |
| **Git Branch** | Git Branch (``) | `⌥` |
| **Git Changes** | File (``) | `📄` |
| **Command Timer / Clock** | Clock (``) | `🕒` |
| **Ahead** | Up Arrow (``) | `⇡` |
| **Behind** | Down Arrow (``) | `⇣` |
| **Python environment** | Python (``) | `py` |
| **Node.js version** | Node.js (``) | `node` |
| **Golang version** | Go (``) | `go` |
| **Rust version** | Rust (``) | `rust` |
| **Terraform workspace** | Terraform (`󱁢`) | `tf` |
| **Kubernetes context** | Kubernetes (`☸`) | `k8s` |
| **AWS profile** | AWS (``) | `aws` |
| **Read-Only lock** | Lock (``) | `🔒` |
| **SSH host** | Server (``) | `ssh` |
| **Background jobs** | Gear (``) | `⚙` |

### 🖼️ Visual Symbols Legend
Here is how the Nerd Font icons render in your terminal:

![Modern Dark Pro Symbols Legend](symbols.png)

### 3. Container Style (`MODERN_DARK_PRO_PILL_STYLE`)
Choose how your capsule segments are wrapped:
- `bracket` (default in theme): Outlines each segment in thin bordered brackets, e.g. `[ 📁 path ]`.
- `round` (default in wizard): Renders solid-background capsules with Powerline rounded caps (`` and ``).
- `none`: Disables capsules, showing clean flat text.

```bash
# Options: "round", "bracket" (default), "none"
export MODERN_DARK_PRO_PILL_STYLE="round"
```

### 4. Capsule Color Style (`MODERN_DARK_PRO_PILL_COLOR_STYLE`)
Applies when `MODERN_DARK_PRO_PILL_STYLE="round"`:
- `solid` (default): Uses each segment's thematic color as the solid background with automatic high-contrast text.
- `dark`: Uses a fixed dark gray background (`#282828`) for all capsules with colored text inside.

```bash
# Options: "solid" (default), "dark"
export MODERN_DARK_PRO_PILL_COLOR_STYLE="solid"
```

### 5. Prompt Layout (`MODERN_DARK_PRO_PROMPT_LAYOUT`)
- `two-line` (default): Capsules and clock on line 1, input prompt character (`❯`) on line 2.
- `single`: All capsules and prompt character (`❯`) on a single line.
- `classic`: Connects capsules and prompt character using classic guide lines (`┌─` and `└─`).

```bash
# Options: "two-line" (default), "single", "classic"
export MODERN_DARK_PRO_PROMPT_LAYOUT="two-line"
```

### 6. Clock Toggle & Position
```bash
# Toggle clock visibility (default: true)
export MODERN_DARK_PRO_SHOW_CLOCK=true

# Clock position: "top" (default, space-aligned on line 1) or "rprompt" (native Zsh RPROMPT)
export MODERN_DARK_PRO_CLOCK_POSITION="rprompt"
```

### 7. Custom Symbols
```bash
# Custom primary prompt symbol (default: ❯)
export MODERN_DARK_PRO_CHAR="❯"

# Custom Git branch icon (overrides Nerd Font defaults)
export MODERN_DARK_PRO_GIT_SYMBOL=""
```

### 8. Command Timer Options
```bash
# Toggle showing command execution duration (default: true)
export MODERN_DARK_PRO_SHOW_EXEC_TIME=true

# Minimum duration in seconds before displaying timer (default: 2)
export MODERN_DARK_PRO_EXEC_TIME_MIN=2
```

### 9. Directory Path Styles
```bash
# Options: "limit" (default), "shrink", or "full"
# - "shrink": ~/d/p/modern-dark-pro-capsule-ohmyzsh
# - "limit":  .../proyectos/modern-dark-pro-capsule-ohmyzsh
# - "full":   ~/dev/proyectos/modern-dark-pro-capsule-ohmyzsh
export MODERN_DARK_PRO_PATH_STYLE="limit"

# Depth level when style is "limit" (default: 3)
export MODERN_DARK_PRO_PATH_DEPTH=3
```

### 10. Clickable Prompt Elements (OSC 8 Hyperlinks)
Automatically disabled in SSH sessions to avoid broken local links:
```bash
# Toggle clickable directory path (default: true)
export MODERN_DARK_PRO_CLICKABLE_PATH=true

# Toggle clickable Git branch link (default: true)
export MODERN_DARK_PRO_CLICKABLE_GIT=true
```

---

## 🎨 Color Palettes

### Night Variant (Default)
Soft, elegant pastel colors optimized for modern OLED and dark displays.
- **Directory**: `#64b5f6` (Light Blue)
- **Git Branch**: `#81c784` (Soft Green)
- **Success**: `#81c784` (Soft Green)
- **Warning**: `#ffb74d` (Soft Orange)
- **Error**: `#e57373` (Soft Red)
- **Execution Time**: `#ba68c8` (Soft Purple)

### Monokai Variant
Classic high-contrast Monokai colors adapted for terminal use.
- **Directory**: `#66d9ef` (Monokai Cyan)
- **Git Branch**: `#a6e22e` (Monokai Green)
- **Success**: `#a6e22e` (Monokai Green)
- **Warning**: `#e6db74` (Monokai Yellow)
- **Error**: `#f92672` (Monokai Pink/Red)
- **Execution Time**: `#ae81ff` (Monokai Purple)

---

## 🌐 Modern Dark Pro Ecosystem

Match your entire development environment with the **Modern Dark Pro** theme family:

| Tool | Repository | Description |
| :--- | :--- | :--- |
| **Zsh / Oh My Zsh (Capsule)** | [modern-dark-pro-capsule-ohmyzsh](https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh) | Capsule/pill-shaped Zsh prompt *(this repo)* |
| **Zsh / Oh My Zsh (Classic)** | [modern-dark-pro-ohmyzsh](https://github.com/dvigo/modern-dark-pro-ohmyzsh) | Minimalist dark-mode Zsh prompt |
| **Warp Terminal** | [modern-dark-pro-warp](https://github.com/dvigo/modern-dark-pro-warp) | Matching color schemes for Warp Terminal |
| **VS Code** | [modern-dark-pro](https://github.com/dvigo/modern-dark-pro) | High-contrast dark theme for Visual Studio Code |
| **Zed Editor** | [modern-dark-pro-zed](https://github.com/dvigo/modern-dark-pro-zed) | Theme family (Night, Monokai, Dracula) for Zed |

---

## 🤝 Contributing

Contributions, bug reports, and feature ideas are welcome! Feel free to open an [issue](https://github.com/dvigo/modern-dark-pro-capsule-ohmyzsh/issues) or submit a pull request. Before opening a PR, run the test suite:

```bash
bash tests/check-colors.sh
```

---

## 📄 Changelog & License

See [CHANGELOG.md](CHANGELOG.md) for release history.

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
