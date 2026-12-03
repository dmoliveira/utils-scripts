# Getting Started

This guide helps you go from clone to verified setup quickly and safely.

## 1) Clone and inspect options

```bash
git clone https://github.com/dmoliveira/utils-scripts.git
cd utils-scripts
make help
```

## 2) Choose your installer

```bash
make install-mac
# optional macOS desktop extras
make install-mac-desktop
# or
make install-debian
# or
make install-unix
```

If you want a preview before changing your machine, run the installer script with `--dry-run`.
For the extra macOS desktop apps, use `./install_my_programs_mac --desktop-extras --dry-run`.

On macOS, the installer also syncs the repo-managed terminal and editor setup into your home directory, including Zsh, tmux, Vim, Starship, Neovim, WezTerm, Ghostty, iTerm2 dynamic profiles, the Rectangle shortcut config, a default JankyBorders config, a starter `skhd` config, the Codex template config, and helper scripts under `~/.local/bin`.

The macOS install also upgrades installed Homebrew formulae and casks. Close apps and stop services first if they must stay available during the update. Use `./install_my_programs_mac --dry-run` to preview without applying package updates, config copies, or the Codex template.

### Included developer CLI tools

The macOS setup includes these additional tools:

| Tool | What it does | Quick start |
| --- | --- | --- |
| [actionlint](cheatsheets/actionlint.md) | Checks GitHub Actions workflow syntax, expressions, and common mistakes. | `actionlint` |
| [gitleaks](cheatsheets/gitleaks.md) | Scans Git history or changed files for likely secrets; `--redact` masks findings in output. | `gitleaks git --redact .` |
| [eza](cheatsheets/eza.md) | Enhances directory listings with Git status, metadata, icons, and tree views. | `eza -la --git --icons=auto .` |

`eza` does not replace `ls` automatically; use it directly or add personal interactive-shell aliases. Avoid relying on it in scripts that expect standard `ls` behavior.

### Optional macOS window tools

Run `make install-mac ARGS="--desktop-extras"` when you also want optional macOS window tools from Homebrew, including `Stats`, `Raycast`, `Rectangle`, `AltTab`, `DockDoor`, `Maccy`, `Espanso`, `Tailscale`, `AppCleaner`, `borders`, `yabai`, and `skhd`.

These are installed but not auto-started by the installer. `borders` reads `~/.config/borders/bordersrc` on launch, and Rectangle will load `~/Library/Application Support/Rectangle/RectangleConfig.json` on its next launch. If you want to use the window-manager services later, start them manually:

```bash
brew services start borders
yabai --start-service
skhd --start-service
```

If you prefer Rectangle or another window manager, you can leave `yabai` and `skhd` installed but disabled.

## 3) Verify your environment

```bash
make verify
make doctor
```

Use `make verify-strict` when you want warnings to fail fast.

## 4) Enable quality gates

```bash
make hooks-install
make pre-commit-install
```

## 5) First productive session

```bash
exec zsh
tmux new -s daily
nvim notes.md
```

## What you get

- shell templates (`zsh`, `starship`, `tmux`)
- practical editor defaults (`nvim`)
- verification and doctor scripts for confidence
- playbooks and cheatsheets for higher throughput

If you get blocked, go to `troubleshooting.md`.
