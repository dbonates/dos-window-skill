# Changelog

## 1.1.1 — 2026-11-21

- Removed CSS rules from another project (`#wiki-search-form`, `.wiki-search-row`).
- Themed select styles no longer depend on `.dw-app`: they work inside `.dw`, `.dw-desk` or `.dw-app`.
- `dos-select.js` closes the list when the page scrolls or the window resizes (the list is positioned only when opened).
- `install.sh` lives at the repository root and installs the `dos-window/` folder.
- Repository includes an illustrated README, a live gallery (`examples/gallery.html`) and licenses.

## 1.1.0

- Themed select: `select[data-dw-select]` + `dos-select.js` (teal popover, full keyboard support, native fallback).
- Disclosure: `details`/`summary` inside windows, with ► and ▼.
- Button reset with `:where()` (zero specificity).
- Rules for normal (EGA‑2) and primary (`.is-hot`, EGA‑10) buttons.
- Review checklist before delivery; Markdown and search guidance.
- Installer backups in `skill-backups/`, outside the `skills/` folder.

## 1.0.0

- First release: EGA tokens and dark theme, IBM VGA 4:3 font, 13 components, skill for Claude Code and Codex.
