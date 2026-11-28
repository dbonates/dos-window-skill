---
name: dos-window
description: Apply the DOS Window design system (text-mode DOS app interface, 16-color EGA palette, IBM VGA bitmap font, double-bordered windows with hard shadows, menu bar and status bar) when creating or reviewing web pages, landing pages, retro sites and HTML prototypes. Use when the user asks for "DOS Window", a DOS/EGA/Turbo Vision/Norton look, or a site styled like monkeyisland.pages.dev.
metadata:
  version: "1.1.1"
---

# DOS Window

Design system for text-mode DOS interfaces in the style of Turbo Vision / Norton: 16 EGA colors, an IBM VGA 9x16 font stretched for 4:3, windows with double white borders and titles over the border, hard shadows without blur, square corners, a top menu bar and a bottom shortcut bar. Two themes: `ega` (default) and `dark` (dark terminal).

## Skill files

- `assets/dos-window.css` — one file containing `@font-face`, tokens for both themes and the `.dw-*` components.
- `assets/fonts/ibm-vga-4x3.woff2` + `FONT-LICENSE.txt` — font (CC BY-SA 4.0).
- `assets/dos-select.js` — DOS-style lists for selectors with `data-dw-select` and a native fallback.
- `assets/template.html` — ready-to-use page skeleton.
- `assets/tokens.json` — JSON tokens (for tools / Tailwind / native apps).
- `references/brand.md` — the full guide: tone, visual principles, layout, themes and accessibility. Read before designing something new.
- `references/components.md` — the 13 components with usage rules and reference HTML. Read before building the page.

## Apply to a project

1. Copy `assets/dos-window.css` and the `assets/fonts/` folder into the project's static assets (keep `fonts/` beside the CSS, or adjust the `@font-face` URL).
2. Load the CSS and set `data-theme="ega"` (or `"dark"`) on `<html>`.
3. Start from `assets/template.html`: `body.dw-desk.dw-app` > `nav.dw-menubar` + `main.dw-view` + `footer.dw-status`.
4. Build the content with the components in `references/components.md`. Reuse existing components before introducing new classes.
5. For interfaces with selectors, include `dos-select.js` with `defer` and mark single-select fields with `data-dw-select`. Check the list while it is **open**. For fields inserted later, call `enhanceDosSelect(select)`.

In frameworks (React, Svelte, Astro…), import the same global CSS and use the same classes. In Tailwind, map `assets/tokens.json` to `theme.extend.colors` instead of copying hex values.

## Required design rules

- **Color:** use tokens only (`var(--win)`, `var(--heading)`, `var(--meta)`, `var(--btn)`…). No standalone hex values or colors outside the EGA palette in the `ega` theme.
- **Type:** use only `var(--font-vga)`, two sizes (16px body text, 32px headings via `.dw-h2`) and weight 400. Hierarchy uses color: yellow = heading/label, cyan = metadata, white = body text. No bold or italics.
- **Shape:** square corners (radius 0). Hard shadows offset right/down (`--shadow-win`, `--shadow-btn`), without blur. No gradients (except the desktop dots), glassmorphism or emoji.
- **Windows:** every content block is a `.dw-win` (blue) / `.grey` (dialogs, media) / `.teal` (lists), with `.dw-win-title` over the border. Leave ≥16px between windows for the shadow.
- **Interaction:** selection uses inverse colors (black/white + a yellow ►); hover changes only text color; pressed buttons move down 4×3px; focus uses a 2px yellow outline.
- **Text:** use the short, factual tone of a 1990s software manual. Mark shortcut letters with `<span class="dw-k">`; use UPPERCASE sections; close dialogs with OK; style filenames as files (`README.TXT`).
- **Icons:** use CP437 glyphs (► ◄ ▲ ▼ ■ • √ [■]) rather than icon libraries.
- **Media:** use 4:3 frames (`.dw-screen`, `.dw-thumb`); render pixel art with `image-rendering: pixelated`.
- **Accessibility:** use native elements (`button`, `a`, `select`, `input`), `aria-pressed`/`aria-current` for state and `aria-label` on glyph-only buttons. Every shortcut shown in the StatusBar must work from the keyboard.
- **Responsive layout:** below ~700px, stack windows in one column and hide `.dw-opt` StatusBar items.

## Review an existing page

Convert the page structure: header → MenuBar, hero → blue window with `.dw-h2`, cards → `.dw-win` grid, navigation lists → List in a teal window, gallery/video → ScreenFrame, footer → StatusBar. Remove decorative animations, gradients, rounded corners and soft shadows. Keep the original text.

## Review before delivery

- Use the CSS, font and script from the same version of this folder when applying or updating the theme. Confirm that the end of the CSS contains `enhanced select` and `disclosures`.
- Compare normal and primary actions in the browser. Both use `.dw-btn`, with the same shadow, padding and border. In EGA, normal actions use `--btn` (EGA‑2). Primary actions use `.is-hot` (EGA‑10), and enabled toggles use `aria-pressed="true"`. In forms, Refresh catalog is a normal action and Save is primary.
- Open lists with mouse/touch and keyboard. Check inverse selection with a yellow ►, arrow keys, Enter, Escape, focus restoration and preservation of the form value. On narrow screens, confirm that the list fits or scrolls locally.
- Check window text, state contrast, navigation and controls for overflow on desktop and mobile. Test every shortcut shown in the footer. For Markdown content, preserve semantics and style headings and emphasis with the surface's color tokens.
