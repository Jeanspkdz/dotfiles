# Windows dotfiles

Install PowerShell 7, Oh My Posh, fnm, Herdr with T3 modules, Warp and Codex. Install FiraCode Nerd Font and Cascadia Code PL, then close Herdr and Warp.

```powershell
git clone https://github.com/Jeanspkdz/dotfiles.git
cd dotfiles
./install.ps1 -WhatIf
./install.ps1
```

Run these commands in PowerShell 7. The installer saves a backup beside each existing file with a unique .bak suffix before replacing it. Open a new terminal after installation.

## Applications

- Herdr includes keyboard shortcuts, appearance settings and the T3 layout. Keep project paths out of shared.json.
- PowerShell loads the Catppuccin Frappé prompt and switches Node versions through fnm.
- Warp uses Koi, vertical tabs, 125% zoom and Cascadia Code PL.

## Personal skills

The installer copies both skills into ~/.agents/skills. Older copies under other names stay in place.

- Use `$jkddocs init` to start project documentation or `$jkddocs adopt` to organize existing docs.
- Use `$jkdankivocab` to review English vocabulary and Spanish meanings before exporting cards to Anki.

For Word documents, install the Documents plugin in Codex. To keep a separate local copy after installation, run this once.

```powershell
$skill = Get-ChildItem ~/.codex/plugins/cache/openai-primary-runtime/documents/*/skills/documents -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($skill) { Copy-Item $skill.FullName ~/.agents/skills/documents -Recurse -ErrorAction Stop }
```

## Sync across computers

Copy edited settings into the repository, review git diff, then commit and push. On another computer, run git pull --ff-only and rerun ./install.ps1.
