## Repository Purpose

A minimal dotfiles repository tracking only actively-used configuration files. No automated setup - just tracked configs that can be optionally symlinked to `$HOME`.

## File Naming Convention

Files are stored **without** a leading dot and map to `$HOME` by prefixing with `.`:
- `zshrc` → `~/.zshrc`
- `gitconfig` → `~/.gitconfig`

Files under `config/` map to `~/.config/` with the same relative path:
- `config/nix/nix.conf` → `~/.config/nix/nix.conf`

## Setup

**Symlink dotfiles (optional):**
```bash
./script/link-dotfiles --dry-run   # Preview what would be linked
./script/link-dotfiles --force     # Create symlinks (backs up existing files)
```

**Create private git config:**
```bash
touch ~/.gitconfig.private && chmod 600 ~/.gitconfig.private
```

**Spotlight and package audit** (mise tasks in `mise.toml`, wrapping `script/`):
```bash
mise run spotlight            # dry run of Spotlight cache exclusions; spotlight:list, spotlight:apply (all sudo)
mise run audit                # audit global cargo/pnpm/npm/bun/yarn/uv packages now
mise run audit:agent:install  # weekly launchd agent; also audit:agent:run/status/uninstall, audit:log
mise run nix:upgrade          # dry run of `nix upgrade-nix`; nix:upgrade:apply upgrades
mise run nix:grant            # App Management for the daemon, only while building an .app-bundle
                              # package (e.g. docker-sbx); nix:revoke turns it off again
```

## Managed Files

| File | Purpose |
|------|---------|
| `zshrc` | Zsh config: Zinit plugins, FZF, Powerlevel10k, PATH setup |
| `zshenv` | Environment variables for shell startup |
| `p10k.zsh` | Powerlevel10k theme config |
| `tmux.conf` | Tmux with vim-style keybindings |
| `gitconfig` | Git: nvim editor/diff/merge, GPG signing, aliases |
| `gitignore` | Global git ignore patterns |
| `gitmessage` | Git commit message template |
| `ripgreprc` | Ripgrep config: hidden files, smart case, line limits |
| `config/nix/nix.conf` | Nix experimental features (nix-command, flakes) |
| `config/nixpkgs/config.nix` | nixpkgs: allow-list of unfree packages (e.g. `docker-sbx`) |
| `npmrc` | npm: skip versions published in the last 7 days |
| `bunfig.toml` | bun: skip versions published in the last 7 days |
| `config/pnpm/config.yaml` | pnpm: skip versions published in the last 7 days |
| `config/uv/uv.toml` | uv: skip versions published in the last 7 days |
| `launchagents/com.jessearmand.package-audit.plist.template` | launchd template for the weekly package audit; rendered by `script/install-package-audit-agent` |

## Key Tools & Dependencies

- **Shell:** Zsh with [Zinit](https://github.com/zdharma-continuum/zinit) plugin manager
- **Theme:** [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- **Search:** FZF (fuzzy finder), ripgrep
- **Editor:** Neovim (all git operations use nvim)
- **Version manager:** [mise](https://mise.jdx.dev/) (`~/.local/bin/mise`)
- **Package source:** CLI tools come from a [Nix profile](nix-migration.md)
  (`nix profile list`); Homebrew is reserved for macOS-specific / daemon tools
  (colima, docker, lsusb, mactop) and casks. Requires `~/.config/nix/nix.conf`
  with `experimental-features = nix-command flakes` — tracked here as
  `config/nix/nix.conf` and linked by `link-dotfiles`. Unfree packages are
  refused unless listed in `config/nixpkgs/config.nix` (linked to
  `~/.config/nixpkgs/config.nix`); flake installables only read it with
  `--impure`, so install and upgrade those with
  `nix profile add --impure nixpkgs#<pkg>` / `nix profile upgrade --impure --all`.

## Git Aliases

```bash
git dc     # diff --cached
git hist   # Pretty graph log with dates
git lol    # Oneline graph log
git lola   # Oneline graph log (all branches)
```

## Not Managed Here

- `~/.config/**` (app-specific configs including mise, LazyVim)
- `~/.claude*`, `~/.codex*` (coding agents)
- Archived configs in `deprecated/`

<!-- entire-agent:begin -->
Read .entire/agent-guide.md for this repository's workflow, source inspection, and verification guidance.
@.entire/agent-guide.md
<!-- entire-agent:end -->
