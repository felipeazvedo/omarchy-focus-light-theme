# Focus Light

![Focus Light on Omarchy](preview.png)

*Neovim in the screenshot uses the optional vscode.nvim plugin; see [VS Code and Neovim](#vs-code-and-neovim).*

An [Omarchy](https://omarchy.org/) theme based on the palette of **Light Modern**, the default light theme of Visual Studio Code. Its dark companion is [Focus Dark](https://github.com/felipeazvedo/omarchy-focus-dark-theme).

> This is an unofficial community theme. It is not affiliated with, sponsored by, or endorsed by Microsoft. Visual Studio Code and VS Code are trademarks of Microsoft Corporation.

## Installation

```bash
omarchy theme install https://github.com/felipeazvedo/omarchy-focus-light-theme
```

Or from the desktop: open the Omarchy menu (`Super + Space`) → **Install** → **Style** → **Theme**, and paste the URL above.

Omarchy installs the theme as `focus-light` and applies it right away. To switch back to it later, pick **Focus Light** in the theme picker (`Super + Ctrl + T`) or run:

```bash
omarchy theme set focus-light
```

Update it with `omarchy theme update`, and remove it with `omarchy theme remove focus-light`.

## Palette

The colors are those of VS Code's Light Modern theme and integrated terminal, as set in [`colors.toml`](colors.toml).

| Key | Color |
|---|---|
| `background` | `#ffffff` |
| `dark_background` | `#f8f8f8` |
| `darker_background` | `#e8e8e8` |
| `lighter_background` | `#e5e5e5` |
| `selection` | `#add6ff` |
| `foreground` | `#3b3b3b` |
| `dark_foreground` | `#616161` |
| `light_foreground` | `#000000` |
| `bright_foreground` | `#000000` |
| `muted` | `#6e7681` |
| `accent` | `#005fb8` |

| Color | Normal | Bright |
|---|---|---|
| red | `#cd3131` | `#f14c4c` |
| orange | `#a31515` | — |
| yellow | `#949800` | `#b5ba00` |
| green | `#107c10` | `#14ce14` |
| cyan | `#0598bc` | `#29b8db` |
| blue | `#0451a5` | `#3b8eea` |
| magenta | `#bc05bc` | `#d670d6` |
| brown | `#795e26` | — |

## What's included

| File | Purpose |
|---|---|
| `colors.toml` | The palette, marked `mode = "light"`. Omarchy generates the colors for the terminal, Hyprland, the bar, btop and other apps from it. The ANSI colors are the light defaults of the VS Code integrated terminal. |
| `vscode-theme.json` | The complete Light Modern theme (UI and syntax colors), with its Light+ and Light (Visual Studio) inheritance resolved into a single file. |
| `icons.theme` | `Yaru-blue` icons. |
| `backgrounds/` | Two 4K (3840×2160) wallpapers: light versions of the faceted geometry and wave ribbons of Focus Dark. Cycle them with `omarchy theme bg next`. |
| `backgrounds/intros/` | A short intro for each wallpaper, a sweep of light that ends on the still, played when you log in and when you switch to the theme. Turn intros off or on with `omarchy theme bg intro toggle`. |

## VS Code and Neovim

- **VS Code** uses the theme Omarchy builds from `vscode-theme.json`, listed as "Omarchy" in the theme picker, with the same colors as Light Modern.
- **Neovim** uses a theme Omarchy generates from the palette in `colors.toml`. Omarchy builds the Neovim colors of every installed theme with its own plugin, aether.nvim, and a theme installed from a repository can't pick another one. Code is highlighted with the terminal colors, so it doesn't look like Light Modern.

For VS Code's highlighting in Neovim, save the file below as `~/.config/nvim/lua/plugins/vscode.lua`. It installs [`Mofiqul/vscode.nvim`](https://github.com/Mofiqul/vscode.nvim) and switches Neovim to it whenever the Omarchy theme is Focus Dark or Focus Light, both when Neovim starts and when you switch themes. Other themes are left alone.

```lua
-- Use vscode.nvim whenever the Omarchy theme is Focus Dark or Focus Light.
local styles = { ["focus-dark"] = "dark", ["focus-light"] = "light" }

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "aether",
  callback = function()
    local file = io.open(vim.fn.expand("~/.local/state/omarchy/current/theme.name"))
    local style = file and styles[file:read("*l")]
    if file then file:close() end
    if style then
      vim.schedule(function()
        require("vscode").setup({ style = style })
        vim.cmd.colorscheme("vscode")
      end)
    end
  end,
})

return {
  { "Mofiqul/vscode.nvim", lazy = true },
}
```

## License

MIT, see [`LICENSE`](LICENSE). `vscode-theme.json` and the colors in `colors.toml` are derived from the `theme-defaults` extension and the terminal color defaults of [Visual Studio Code](https://github.com/microsoft/vscode), © Microsoft Corporation, MIT License; the full notice is in `LICENSE`.
