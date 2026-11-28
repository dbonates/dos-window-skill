# DOS Window — components

Each component has a guide and reference HTML. The base CSS is `assets/dos-window.css`. For selection lists that open in the theme, also use `assets/dos-select.js`.

## Desk

The frame for the entire page: a menu bar at the top, a dotted blue desktop in the middle, and a status bar at the bottom.

- `body` (or a wrapper) receives `dw-desk dw-app`. The grid is `auto / 1fr / auto`.
- Content goes in `main.dw-view`, which defines gaps and padding; set up columns with `grid-template-columns` specific to each page.
- Wide desktop: the page does not scroll; each window scrolls internally with `.dw-scroll`. Below ~700px, stack windows in one column and allow the page to scroll.
- The consumer supplies menu items, window content, and status bar shortcuts.

```html
<div class="dw-desk dw-app">
  <nav class="dw-menubar" aria-label="Main">
    <span aria-hidden="true">≡</span>
    <button class="dw-menu-btn" aria-current="page"><span class="dw-k">V</span>iewer</button>
    <button class="dw-menu-btn">The <span class="dw-k">w</span>all</button>
    <button class="dw-menu-btn"><span class="dw-k">O</span>ptions</button>
    <span class="dw-right">SITE NAME · subtitle</span>
    <button class="dw-menu-btn"><span class="dw-k">A</span>bout</button>
  </nav>
  <main class="dw-view" style="grid-template-columns: 200px 1fr; padding-top: 24px">
    <section class="dw-win teal" aria-labelledby="d1"><h2 class="dw-win-title" id="d1">Index</h2>
      <div class="dw-list"><button class="dw-list-item" aria-pressed="true">First item</button><button class="dw-list-item">Second item</button></div>
    </section>
    <section class="dw-win" aria-labelledby="d2"><h2 class="dw-win-title" id="d2">Info</h2><span class="dw-win-close">[<b>■</b>]</span>
      <p class="dw-meta" style="margin:0">October 1990 · desk with windows</p>
    </section>
  </main>
  <footer class="dw-status">
    <span><span class="dw-k">← →</span> Item</span>
    <span class="dw-opt"><span class="dw-k">C</span> Compare</span>
    <span class="dw-right">3 sections · 12 items</span>
  </footer>
</div>
```

## MenuBar

A grey bar fixed at the top with the site's views, each with a red shortcut letter.

- `nav.dw-menubar` > `button.dw-menu-btn`. The current view has `aria-current="page"` (green `menu-on` background); an open menu has `aria-expanded="true"` (inverted, `hotkey-inverse` hotkey).
- Mark the shortcut letter with `<span class="dw-k">`; the Alt+letter shortcut must work.
- `.dw-right` pushes the site title to the right (with an ellipsis if space is limited). On mobile, hide the view items and show only ≡.

```html
<div class="dw">
  <nav class="dw-menubar" aria-label="Main">
    <span aria-hidden="true">≡</span>
    <button class="dw-menu-btn" aria-current="page"><span class="dw-k">V</span>iewer</button>
    <button class="dw-menu-btn">The <span class="dw-k">w</span>all</button>
    <button class="dw-menu-btn" aria-expanded="true">V<span class="dw-k">e</span>rsions</button>
    <button class="dw-menu-btn">CRT l<span class="dw-k">a</span>b</button>
    <button class="dw-menu-btn"><span class="dw-k">T</span>heme</button>
    <span class="dw-right">SITE NAME · 13 versions, side by side</span>
    <button class="dw-menu-btn">A<span class="dw-k">b</span>out</button>
  </nav>
</div>
```

## StatusBar

A grey footer bar that lists keyboard shortcuts for the current view and a numerical summary on the right.

- `footer.dw-status`; each shortcut is `<span><span class="dw-k">KEY</span> Action</span>`.
- Less important shortcuts use `.dw-opt` and disappear on narrow screens.
- `.dw-right` holds counts ("8 editions · 13 modes") or a hint (`.dw-hint`, in red) after an action, such as "Link copied".

```html
<div class="dw">
  <footer class="dw-status">
    <span><span class="dw-k">← →</span> Version</span>
    <span><span class="dw-k">↑ ↓</span> Scene</span>
    <span><span class="dw-k">C</span> Compare</span>
    <span class="dw-opt"><span class="dw-k">Z</span> Zoom</span>
    <span class="dw-opt"><span class="dw-k">R</span> CRT</span>
    <span class="dw-right">8 editions · 13 modes · 12 scenes</span>
  </footer>
</div>
```

## Window

The layout unit: a box with a 6px white double border, a title centered over the top border, and a hard shadow to the right and bottom.

- `section.dw-win` with `h2.dw-win-title` (the title background inherits the window background and "cuts" the border). Optional close button: `<button class="dw-win-close" aria-label="Close">[<b>■</b>]</button>`.
- Variants: default blue (content, info), `.grey` (dialogs, README, image frame with `.screenwin`), `.teal` (navigation lists).
- Leave at least 16px between windows and 14×12px free to the right and bottom for the shadow.
- Long content scrolls inside a `.dw-scroll` with a defined height, rather than scrolling the page.
- In the dark theme, the border becomes a solid 2px line and the title becomes a grey strip aligned left, without changing the HTML.

```html
<div class="dw-desk" style="display:grid;grid-template-columns:repeat(3,1fr);gap:30px;padding:28px 40px 34px 24px">
  <section class="dw-win" aria-labelledby="w1">
    <h2 class="dw-win-title" id="w1">Version info</h2>
    <span class="dw-win-close">[<b>■</b>]</span>
    <p class="dw-meta" style="margin:0">Blue · default window</p>
    <p class="dw-p" style="margin-top:6px">Body text in white on EGA blue.</p>
  </section>
  <section class="dw-win grey" aria-labelledby="w2">
    <h2 class="dw-win-title" id="w2">README.TXT</h2>
    <span class="dw-win-close">[<b>■</b>]</span>
    <p class="dw-p">Grey · dialogs, files, frames around media.</p>
  </section>
  <section class="dw-win teal" aria-labelledby="w3">
    <h2 class="dw-win-title" id="w3">Scenes</h2>
    <p class="dw-p">Teal · navigation lists.</p>
  </section>
</div>
```

## Button

A green block with black text and a solid black shadow; on click it "sinks" 4×3px.

- `button.dw-btn`. Group buttons in `.dw-btns` (18px gap so shadows do not collide).
- In EGA, `.dw-btn` uses EGA‑2 and `.dw-btn.is-hot` uses EGA‑10. Use the first for actions such as Refresh and the second for primary actions such as Save.
- Toggle/segmented controls (zoom 1x/2x/4x, CRT on/off): `aria-pressed="true"` makes the button light green. Primary dialog action (OK): `.is-hot`.
- Optional hotkey with `.dw-k` (white on the resting button, red when active).
- Hover changes only the text color to white; do not change the background.
- Works best on a grey window; use few buttons on blue.
- Dark theme: the block disappears and the label sits between `[ ]`; when active it becomes a blue strip.

```html
<div class="dw-win grey" style="margin:22px 34px 30px 20px;box-shadow:none">
  <div class="dw-btns">
    <button class="dw-btn"><span class="dw-k">C</span>ompare</button>
    <button class="dw-btn">Copy <span class="dw-k">l</span>ink</button>
    <button class="dw-btn" aria-pressed="true">1x</button>
    <button class="dw-btn">2x</button>
    <button class="dw-btn is-hot">OK</button>
    <button class="dw-btn" disabled>Reset all</button>
  </div>
</div>
```

## List

A single-choice navigation list: the current item is inverted (black with white text) with a yellow ► on the left.

- `.dw-list` > `button.dw-list-item`; the current item has `aria-pressed="true"` (or `aria-current="true"`).
- Place it inside a `.dw-win.teal`. Long items wrap onto two lines; do not truncate them.
- Navigate with ↑ ↓ and announce the shortcut in the StatusBar.
- On mobile, turn it into a `repeat(auto-fill, minmax(150px, 1fr))` grid.

```html
<div class="dw-desk" style="padding:26px 40px 30px 24px">
  <section class="dw-win teal" aria-labelledby="l1" style="width:240px">
    <h2 class="dw-win-title" id="l1">Scenes</h2>
    <div class="dw-list">
      <button class="dw-list-item">Opening logo</button>
      <button class="dw-list-item" aria-pressed="true">Title screen</button>
      <button class="dw-list-item">The lookout</button>
      <button class="dw-list-item">The docks</button>
      <button class="dw-list-item">Bar, inside</button>
    </div>
  </section>
</div>
```

## ScreenFrame

A frame for a 4:3 image or video: magenta caption above, black screen with 2px rules, and a grey button bar below.

- `section.dw-win.screenwin` > `.dw-cap` + `.dw-screen` (with `<img class="px">` or `<canvas>`) + `.dw-foot`.
- The caption can carry `.dw-tag` (yellow A) and `.dw-tag.b` (pink B) labels for comparisons.
- Always use `image-rendering: pixelated` and integer scaling (1x, 2x, 4x) for pixel art.
- Use `aspect-ratio: 8 / 3` on `.dw-screen` for two images side by side.
- The consumer supplies the media and the `alt`.

```html
<div class="dw-desk" style="padding:24px 40px 30px 24px">
  <section class="dw-win screenwin" aria-label="Screen" style="width:400px">
    <div class="dw-cap"><span aria-hidden="true">▪</span><span><span class="dw-tag">A</span> PC 16-color · EGA</span><span aria-hidden="true">▼ ▲</span></div>
    <div class="dw-screen"><div class="ph">[ 320×200 image, pixelated ]</div></div>
    <div class="dw-foot">
      <div class="dw-btns"><button class="dw-btn"><span class="dw-k">C</span>ompare</button><button class="dw-btn">Copy <span class="dw-k">l</span>ink</button></div>
      <div class="dw-btns" style="column-gap:12px"><span>Zoom</span><button class="dw-btn" aria-pressed="true">1x</button><button class="dw-btn">2x</button></div>
    </div>
  </section>
</div>
```

## InfoPanel

Content typography inside a blue window: cyan metadata, 32px yellow title, cyan rule, list with ■ markers, and definition list.

- `.dw-meta` (dates, specs), `.dw-h2` (the only large text), `hr.dw-rule`, `ul.dw-notes`, `dl.dw-dl`, `.dw-h3` for UPPERCASE sections, `.dw-p` for paragraphs (max. 90ch).
- Establish hierarchy by color, never by weight: yellow = title/label, cyan = metadata, white = text.
- In a grey window, `dt` automatically turns blue.

```html
<div class="dw-desk" style="padding:24px 40px 30px 24px">
  <section class="dw-win" aria-labelledby="i1" style="width:420px">
    <h2 class="dw-win-title" id="i1">Version info</h2>
    <span class="dw-win-close">[<b>■</b>]</span>
    <p class="dw-meta" style="margin:0">October 1990 · 12-verb text interface</p>
    <h3 class="dw-h2">PC Floppy Disk: 16-Color Version</h3>
    <p class="dw-meta">EGA / VGA / Tandy · 320×200 · 16 colors</p>
    <hr class="dw-rule">
    <ul class="dw-notes">
      <li>Standard EGA palette.</li>
      <li>The baseline artwork for every later port.</li>
    </ul>
    <dl class="dw-dl">
      <dt>Output</dt><dd>1600×1200 per screen</dd>
      <dt>Scaling</dt><dd>Nearest neighbour, 4:3</dd>
    </dl>
  </section>
</div>
```

## Field

Native controls styled for DOS: teal select with a drawn ▼, range with a teal track and a square yellow handle with shadow.

- For a selector that opens in the theme, associate `label for` with a single-selection `select` that has `id` and `data-dw-select`. Load `dos-select.js` with `defer`. The script uses a teal popover, preserves the original select for forms, and retains the native fallback where Popover is unavailable. When inserting the field dynamically, call `enhanceDosSelect(select)`; after changing only `.value` in code, dispatch `change` to update the label.
- The `.dw-select` class is reserved for a field with a native popup styled only when closed. Use one of the two patterns for each field.
- Slider: `.dw-range` > `label` + `input[type=range]` + `output` with the value in cyan.
- Selected option marker in dialogs: `.dw-chk` with `<b>[√]</b>`.
- Always use native elements with `label for`; do not recreate selects with divs.

```html
<div class="dw-desk" style="padding:24px 40px 30px 24px">
  <section class="dw-win" aria-labelledby="f1" style="width:400px">
    <h2 class="dw-win-title" id="f1">Settings</h2>
    <div class="dw-lrow">
      <label for="f-mon">Monitor</label>
      <select id="f-mon" name="monitor" data-dw-select><option>31 kHz VGA</option><option>15 kHz TV</option></select>
    </div>
    <div class="dw-range">
      <label for="f-scan">Scanline strength</label>
      <input id="f-scan" type="range" min="0" max="100" value="60">
      <output for="f-scan">0.60</output>
    </div>
    <p style="margin:10px 0 0"><span class="dw-chk"><b>[√]</b> Nearest-neighbour scaling</span></p>
  </section>
</div>
```

For expandable reading items, use `details` and `summary` inside a
window. The CSS applies ► when closed and a yellow ▼ over an inverted
selection when open.

## Dropdown

A grey dropdown menu with an inner black rule, mark/label/shortcut columns, and a hard shadow.

- `.dw-dropdown[role=menu]` > `button.dw-dd-item[role=menuitem]` with three `span` elements: mark (√ or empty), label with `.dw-k`, shortcut (`.ms`). Separator: `.dw-dd-sep`.
- Hover/focus inverts the item (black/white) and the hotkey turns light red. Disabled: `aria-disabled="true"`, dark grey.
- Opens directly below `dw-menu-btn` (with `aria-expanded="true"`), with `fixed` positioning; Esc closes it; ↑ ↓ navigate.

```html
<div class="dw-desk" style="padding:20px 40px 30px 24px">
  <div class="dw-dropdown" role="menu" aria-label="Options" style="width:260px">
    <button class="dw-dd-item" role="menuitem"><span>√</span><span><span class="dw-k">C</span>RT shader</span><span class="ms">R</span></button>
    <button class="dw-dd-item" role="menuitem"><span></span><span><span class="dw-k">Z</span>oom 2x</span><span class="ms">Z</span></button>
    <div class="dw-dd-sep" role="separator"></div>
    <button class="dw-dd-item" role="menuitem"><span></span><span>Copy <span class="dw-k">l</span>ink</span><span class="ms">L</span></button>
    <button class="dw-dd-item" role="menuitem" aria-disabled="true"><span></span><span><span class="dw-k">E</span>xport</span><span class="ms">E</span></button>
  </div>
</div>
```

## Timeline

A horizontal navigator in order: colored group/year bands, labeled thumbnails, and a segmented track with a yellow handle.

- Bands: `.dw-band` (+ `.b1` `.b2` `.b3`) spanning the group's columns.
- Items: `button.dw-thumb` > `img.th` (4:3, optional) + `.lab` with `<small>` for the second line. The current item has `.is-a` (yellow border, teal label).
- Track: `.dw-track` with `.arr` ◄ ► (with `aria-label`), proportional `.seg`/`.seg.alt`, and `.dw-knob` positioned by `left`.
- Many columns: wrap in `.dw-scroll` with horizontal scrolling; ← → change the item.

```html
<div class="dw-desk" style="padding:24px 40px 30px 24px">
  <section class="dw-win grey" aria-labelledby="t1">
    <h2 class="dw-win-title" id="t1">Versions, in release order</h2>
    <div class="g" style="margin-bottom:4px">
      <div class="dw-band" style="grid-column:span 2">1990</div><div class="dw-band b1">1991</div><div class="dw-band b2">1992</div>
    </div>
    <div class="g">
      <button class="dw-thumb is-a"><span class="lab">PC 16-col <small>EGA</small></span></button>
      <button class="dw-thumb"><span class="lab">PC 256-c <small>VGA</small></span></button>
      <button class="dw-thumb"><span class="lab">Amiga <small>OCS/ECS</small></span></button>
      <button class="dw-thumb"><span class="lab">PC CD <small>VGA</small></span></button>
    </div>
    <div class="dw-track" style="margin-top:8px">
      <button class="arr" aria-label="Previous">◄</button>
      <span class="seg" style="flex:3">12-verb text interface</span>
      <span class="seg alt">9-verb</span>
      <button class="arr" aria-label="Next">►</button>
      <span class="dw-knob" style="left:22%" aria-hidden="true"></span>
    </div>
  </section>
</div>
```

## Dialog

A grey window resembling a text file or settings box, closed by a single centered OK button.

- `section.dw-win.grey[role=dialog]` with a file-style title (`README.TXT`, `SETUP.CFG`) and `button.dw-win-close`.
- Content: numbered index, `.dw-dl`, `.dw-chk` lines, `.dw-p` paragraphs. OK: `.dw-btn.is-hot` inside centered `.dw-btns`.
- On wide desktops, dialogs can float and be dragged by the title bar; inactive dialogs lose the double border (it becomes solid 2px). Esc closes them.

```html
<div class="dw-desk" style="padding:26px 40px 30px 24px">
  <section class="dw-win grey" role="dialog" aria-labelledby="g1" style="width:440px">
    <h2 class="dw-win-title" id="g1">README.TXT</h2>
    <button class="dw-win-close" aria-label="Close">[<b>■</b>]</button>
    <ol class="toc"><li>Capture settings</li><li>Sources</li><li>Small print</li></ol>
    <dl class="dw-dl" style="margin-top:0">
      <dt>Emulator</dt><dd>ScummVM</dd>
      <dt>Output</dt><dd>1600×1200</dd>
    </dl>
    <p class="dw-p" style="margin-top:8px"><span class="dw-chk"><b>[√]</b> 4:3 aspect correction</span></p>
    <div class="dw-btns" style="justify-content:center;margin-top:12px;padding-bottom:6px"><button class="dw-btn is-hot">OK</button></div>
  </section>
</div>
```

## Reading and searching documents

When the screen displays Markdown, preserve the structure of headings, lists,
tables, and code. Use window tokens for hierarchy and contrast.
If there is a Raw mode, use a `.dw-btn[aria-pressed]` button to switch
between formatted reading and the original source. Render the source as
literal text in `pre`; treat Markdown from users as untrusted content.

For a simple search, use `input[type="search"]` with a visible label and
`.dw-btn` to submit. Keep the results area in the same window and
show the empty state when the query returns no items.

## Console

Green text output on black (`pre.dw-console`) and a floating notification (`.dw-toast`) for short confirmations.

- Console: values, presets, logs. Same font and size as the rest; no colored syntax highlighting.
- Toast: centered above the StatusBar, `role="status"`, disappears on its own; it can include a read-only `input` (copied link).

```html
<div class="dw-desk" style="display:grid;grid-template-columns:1fr 1fr;gap:30px;padding:24px 40px 30px 24px;align-items:start">
  <pre class="dw-console">C:\&gt; crt --preset hyllian
scanlines .... 0.60
mask ......... aperture
OK</pre>
  <div class="dw-toast" role="status">
    Link copied
    <input aria-label="Shareable link" value="https://example.com/#v=ega&amp;s=3" readonly>
  </div>
</div>
```
