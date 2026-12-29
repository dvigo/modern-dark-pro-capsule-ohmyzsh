# Changelog

All notable changes to **Modern Dark Pro Capsule** are documented in this file.

## [1.1.0] - 2026-12-29

### Added
- **Custom 256-color palette (`MODERN_DARK_PRO_VARIANT="custom"`)** with per-segment `MODERN_DARK_PRO_COLOR_<ITEM>` overrides and automatic light/dark capsule text contrast (#2, thanks @BartekJagniatkowski).
- **Full-screen interactive setup wizard (`wizard.sh`)** with alternate screen buffer, live prompt preview, built-in custom color editor, and 5-language support (EN, ES, FR, DE, ZH) (#2).
- **Plugin manager & pure Zsh entrypoint** (`modern-dark-pro-capsule.plugin.zsh`) supporting Zinit, Antidote, Antigen, Zimfw, Sheldon, and standalone Zsh.
- **Automated test suite** (`tests/check-colors.sh` and `tests/check-menu.py`) covering palette parity, contrast rules, hostile input handling, and PTY wizard navigation.
- **`.gitattributes`** enforcing LF line endings on all scripts and theme files (fixes #1).

### Fixed
- Prevented duplicate `ZSH_THEME` / `MODERN_DARK_PRO_*` lines and preserved custom user exports when re-running `wizard.sh` (#2).
- Fixed repository URL in the header comment of `modern-dark-pro-capsule.zsh-theme`.
- Fixed Windows/WSL CRLF `/bin/bash^M: bad interpreter` errors on clone (#1).

### Changed
- Upgraded `README.md` with one-liner installation, plugin manager snippets, Nerd Font quick-install tip, feature comparison, and Modern Dark Pro Ecosystem links.

## [1.0.0] - 2026-08-28

### Added
- Capsule/pill-shaped Oh My Zsh theme with **Night** and **Monokai** palettes (24-bit TrueColor + 256-color fallback).
- Zero-subshell `REPLY`-based rendering with directory/PATH caching.
- Git branch capsule with exact ahead/behind commit counts, file & diff shortstat capsule (`+insertions -deletions`), and active Git operation indicators (`REBASING`, `MERGING`, `CHERRY-PICKING`, `BISECTING`, `REVERTING`).
- Clickable OSC 8 hyperlinks for directory path and remote Git branch.
- Developer runtime & cloud capsules: Python (venv/Conda), Node.js, Go, Rust, Terraform, Kubernetes, AWS.
- Command execution timer, right-aligned clock (`top` / `RPROMPT`), SSH badge, read-only lock, background jobs counter, and root/sudo `#` indicator.
- Prompt variable sanitization against Zsh percent-expansion injection.
