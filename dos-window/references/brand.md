# DOS Window

A web interface styled as a text-mode DOS application in the Turbo Vision / Norton tradition: a 16-color EGA palette, IBM VGA bitmap font, double-bordered windows with hard shadows, a top menu bar and a bottom shortcut bar. Built from the actual CSS of [monkeyisland.pages.dev](https://monkeyisland.pages.dev/) (The Paninos off-line), generalized for any site. Two themes are available: **EGA (classic)** and **Dark terminal**, the site's own alternate mode.

## Usage

1. Copy `assets/dos-window.css` and `assets/fonts/` into the project and load `dos-window.css` (tokens, font and components in one file).
2. Set `data-theme="ega"` (or `"dark"`) on `<html>`.
3. Build the page with the `dw-*` classes. The standard skeleton:

```html
<body class="dw-desk dw-app">
  <nav class="dw-menubar">
    <button class="dw-menu-btn" aria-current="page"><span class="dw-k">V</span>iewer</button>
    <button class="dw-menu-btn">The <span class="dw-k">w</span>all</button>
    <span class="dw-right">SITE NAME · subtitle</span>
  </nav>
  <main class="dw-view"> … .dw-win windows … </main>
  <footer class="dw-status">
    <span><span class="dw-k">← →</span> Version</span>
    <span class="dw-right">8 items · 13 modes</span>
  </footer>
</body>
```

`--u` scales everything (default 1; the CSS raises it to 2 on screens ≥3200×1700). All measurements use `calc(Npx * var(--u))`.

## Font

**IBM VGA 4:3**: WebPlus IBM VGA 9x16, stretched ×1.35 vertically to simulate the 4:3 pixels of a CRT monitor. File: `assets/fonts/ibm-vga-4x3.woff2` (16 KB), loaded by `dos-window.css` as the `"IBM VGA 4:3"` family and exposed through `--font-vga`. Covers the full CP437 set (►■▼√ and box drawing) plus Latin-1, including Portuguese accents.

- Only two sizes: **16px** for everything, **32px** for content headings. Line-height 1.35.
- Always weight 400. No bold or italics: use color for emphasis (yellow headings, cyan metadata).
- `-webkit-font-smoothing: none`. Use `image-rendering: pixelated` for pixel art.

## Content principles

- Use the tone of a 1990s software manual: short, technical and factual. Noun phrases ("12-verb text interface", "Standard EGA palette.").
- Menu and button labels use Title case, with a **shortcut letter** marked by `.dw-k` (red on grey, white inside buttons): `<span class="dw-k">C</span>ompare`. Every displayed shortcut must work from the keyboard.
- Section headings use 16px UPPERCASE (`.dw-h3`). Text files look like filenames: `README.TXT`.
- Dialogs close with **OK**. Put confirmations and status in the footer bar rather than modals.
- Use CP437 glyphs for icons: ► ◄ ▲ ▼ ■ • · ←→ ↑↓ and `[■]` to close.
- No emoji or modern vector illustrations.

## Visual principles

- **Color:** use only the 16 EGA colors (`ega-0`…`ega-15`). Always use semantic tokens (`win`, `bar`, `heading`, `meta`, `btn`…) rather than standalone hex values. Each surface has its own text color: `ink` on blue `win`, `ink-on-light` on grey/teal/green.
- **Desktop:** blue `desk` with a grid of 1px `desk-dot` dots every 4px (`.dw-desk`).
- **Windows:** a white `win-border`, `double` border with `stroke-window` thickness (6px), a centered title *over* the top border (`.dw-win-title`) and `[■]` on the left. Three backgrounds: blue (`.dw-win`), grey (`.grey`, dialogs and frames), teal (`.teal`, lists).
- **Shadows:** always hard, without blur, offset right and down: `shadow-win` 14×12 on windows, `shadow-btn` 8×6 on buttons, `shadow-chip` 4×3 on handles. All become `none` in the dark theme.
- **Corners:** square. `radius-none` is the only radius.
- **Inverse colors indicate selection:** selected items turn black with white text (`select-bg`/`select-ink`) and a yellow ►. Hover only brightens the text.
- **Pressed buttons** move down 4×3px and their shadows shrink accordingly (`:active`).
- **Focus:** a 2px yellow outline with a 2px offset (`focus`).
- **Media:** always in a 4:3 frame (`.dw-screen`, `.dw-thumb`) with a 2px `frame` border and a magenta caption (`.dw-cap`) above.
- **Gradients, blur, decorative transparency:** do not use them. The desktop dot pattern is the only gradient.

## Layout

- Fixed grid: menu bar (auto) / desktop (1fr) / status bar (auto). The page does not scroll on desktop; each window scrolls internally (`.dw-scroll`).
- Window gap: `space-6` (16px), ×1.85 horizontally; window padding: `space-5`/`space-4`; button spacing: `space-7` to leave room for shadows.
- Below ~700px, windows stack in one column, the page scrolls and status bar items marked `.dw-opt` disappear.

## Themes

| | EGA (classic) | Dark terminal |
|---|---|---|
| Background | dotted EGA blue | solid `#0c0c0c` |
| Window | double white border, title over the border | 2px `#303030` border, grey title bar aligned left |
| Button | green block with shadow | text in `[ ]`, blue `#005faf` when on |
| Shadow | hard, 82% black | none |
| Accent | yellow / cyan | blue `#5fafff` |

Structural differences live in `[data-theme="dark"]` in `dos-window.css`; color differences live in the tokens.

## Accessibility

- Main color pairs pass 4.5:1 (white on blue 8.6:1, black on grey 9.0:1, black on green 6.6:1, yellow and cyan on blue).
- Exception inherited from the original: red `ega-4` hotkeys on grey reach ≈2.9:1. Use red only to mark a letter within a readable label, never for an entire text label.
- Use real `<button>`, `<a href>`, `<select>` and `<input type="range">` elements; `aria-pressed` / `aria-current` for state; `aria-label` on glyph-only buttons (◄ ►).

## Components

Desk, MenuBar, StatusBar, Window, Button, List, ScreenFrame, InfoPanel, Field, Dropdown, Timeline, Dialog and Console: each has usage guidance and reference HTML in `references/components.md`. These components use CSS; enhanced selectors also use `assets/dos-select.js`.
