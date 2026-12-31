# dotfiles

Personal dotfiles for Windows.

## Contents

| Program | Description |
| --- | --- |
| [herdr](#herdr) | T3 workspace layout, keyboard shortcuts and appearance |
| [Warp](#warp) | Terminal theme, tabs, input position and typography |
| [Oh My Posh](#oh-my-posh) | Catppuccin Frappé prompt |
| [PowerShell](#powershell) | PowerShell 7 profile with Oh My Posh and fnm |
| [Codex](#codex) | Personal skills for project documentation and Anki vocabulary |

## Install

Install the [prerequisites](#prerequisites) for the programs you use. Close herdr and Warp, then run these commands in PowerShell 7.

```powershell
git clone https://github.com/Jeanspkdz/dotfiles.git
cd dotfiles
.\install.ps1 -WhatIf
.\install.ps1
```

Review the preview before running the last command. The [installer](install.ps1) copies all configurations and saves each existing destination file beside the original with a unique `.bak.<id>` suffix. Open a new terminal to load the profile.

To share edits, copy the updated files into the repository, review `git diff`, commit and push. On another computer, run these commands from the repository root.

```powershell
git pull --ff-only
.\install.ps1
```

## herdr

The [T3 layout](herdr/layouts/herdr-t3.json) opens with the Files and Changes panels and a 202-pixel sidebar. The terminal uses FiraCode Nerd Font at 110% zoom with ligatures disabled.

| Shortcut | Action |
| --- | --- |
| Ctrl+Shift+T | Open a tab |
| Ctrl+Tab | Switch to the next tab |
| Ctrl+Shift+Tab | Switch to the previous tab |
| Alt+H | Move to the pane on the left |

See [all shortcuts](herdr/keys.json). When updating [shared.json](herdr/shared.json), copy only the interface preferences listed there. The local file can also contain private project paths.

## Warp

[Warp settings](warp/settings.toml) use the Koi theme, vertical tabs, 125% zoom and a bottom-pinned input. Cascadia Code PL is set to 13 for terminal text and 14 for notebooks.

## Oh My Posh

The [Catppuccin Frappé theme](oh-my-posh/catppuccin_frappe.omp.json) installs in `$HOME\oh-my-posh`. The PowerShell profile loads it when a session starts.

## PowerShell

The [PowerShell 7 profile](shell/Microsoft.PowerShell_profile.ps1) initializes Oh My Posh and enables automatic Node.js version switching with `fnm env --use-on-cd`. The installer uses the Windows Documents folder, including when redirected to OneDrive.

## Codex

Run ./install.ps1 -SkillsOnly to link personal skills globally for Codex and Claude Code. Git pull updates linked skills. Existing independent folders are preserved.

| Skill | What it does |
| --- | --- |
| [jpdocs](skills/jpdocs/SKILL.md) | Starts project documentation with `$jpdocs init`, adopts existing docs with `adopt`, updates them with `sync` and prepares release notes with `release <version>`. |
| [jkdankivocab](skills/jkdankivocab/SKILL.md) | Collects English vocabulary from a conversation, reviews Spanish meanings with you and exports an Anki CSV after approval. |

For Word documents, install the Documents plugin in Codex. To keep a separate local copy of its skill, run this once after installation.

```powershell
$skill = Get-ChildItem ~/.codex/plugins/cache/openai-primary-runtime/documents/*/skills/documents -Directory |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1
if ($skill) {
    Copy-Item $skill.FullName ~/.agents/skills/documents -Recurse -ErrorAction Stop
}
```

## Prerequisites

- Git and PowerShell 7 for installation
- herdr with T3 modules and FiraCode Nerd Font for the workspace
- Warp and Cascadia Code PL for the terminal
- Oh My Posh and fnm on PATH for the PowerShell profile
- Codex for the personal skills and Anki to import the vocabulary CSV
