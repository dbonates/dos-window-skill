<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/img/cover-dark.png">
    <img src="docs/img/cover.png" alt="DOS Window" width="960">
  </picture>
</p>

<p align="center">
  DOS-style interfaces for the web.<br>
  EGA colors, IBM VGA type, double borders and hard shadows.<br>
  CSS components and an agent skill for Claude Code and Codex.
</p>

## Install

```bash
git clone https://github.com/dbonates/dos-window-skill.git
cd dos-window-skill
./install.sh
```

Use `./install.sh claude` or `./install.sh codex` to install for one agent only. Restart your agent session after installing. Existing installations are backed up outside the skills folder; Codex installs respect `CODEX_HOME`.

To update, run `git pull && ./install.sh`.

## Use with an agent

Ask Claude Code or Codex:

```text
Build a landing page using DOS Window.
```

The skill includes the stylesheet, IBM VGA font, page template, component examples and a review checklist. Choose the classic `ega` theme or the `dark` theme.

## Use in any web project

Copy `dos-window/assets/` into your project, keeping `fonts/` beside the stylesheet:

```html
<html lang="en" data-theme="ega">
  <head>
    <link rel="stylesheet" href="dos-window.css">
    <script src="dos-select.js" defer></script>
  </head>
  <body class="dw-desk">
    <section class="dw-win">
      <h1 class="dw-win-title">HELLO.TXT</h1>
      <p class="dw-p">Welcome to DOS Window.</p>
      <button class="dw-btn is-hot">OK</button>
    </section>
  </body>
</html>
```

The JavaScript is optional and adds themed dropdowns to `select[data-dw-select]`. Switch themes with `data-theme="dark"`.

See the [component gallery](examples/gallery.html), [page template](dos-window/assets/template.html), [design guide](dos-window/references/brand.md), [component reference](dos-window/references/components.md) and [design tokens](dos-window/assets/tokens.json).

## Credits

Code and documentation: [MIT](LICENSE). IBM VGA font by VileR, [int10h.org](https://int10h.org/oldschool-pc-fonts/), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Include the font credit on sites that use it.
