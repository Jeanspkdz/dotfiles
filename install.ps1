[CmdletBinding(SupportsShouldProcess)]
param([string]$Root=$HOME, [switch]$SkillsOnly)
$ErrorActionPreference='Stop'
$docs=[Environment]::GetFolderPath('MyDocuments')
$local=$env:LOCALAPPDATA
if ($Root -ne $HOME) {
    $docs="$Root/Documents"
    $local="$Root/AppData/Local"
}
foreach ($skill in Get-ChildItem "$PSScriptRoot/skills" -Directory) {
    if (!(Test-Path "$($skill.FullName)/SKILL.md")) { continue }
    foreach ($base in '.agents/skills','.claude/skills') {
        $parent = Join-Path $Root $base
        $link = Join-Path $parent $skill.Name
        $existing = Get-Item -LiteralPath $link -Force -ErrorAction SilentlyContinue
        if ($existing) {
            if ($existing.Target -ne $skill.FullName) { Write-Warning "Existing path preserved: $link" }
            continue
        }
        if ($PSCmdlet.ShouldProcess($link,'Link personal skill')) {
            [IO.Directory]::CreateDirectory($parent) | Out-Null
            try { New-Item -ItemType SymbolicLink -Path $link -Target $skill.FullName -ErrorAction Stop | Out-Null }
            catch {
                if (!$IsWindows) { throw }
                New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
            }
        }
    }
}
if ($SkillsOnly) { return }
$folders=@{
    herdr="$Root/.config/herdr-app"

    'oh-my-posh'="$Root/oh-my-posh"
    warp="$local/warp/Warp/config"
    shell="$docs/PowerShell"
}
foreach ($folder in $folders.Keys) {
    $source=Join-Path $PSScriptRoot $folder
    foreach ($file in Get-ChildItem $source -Recurse -File) {
        $target=Join-Path $folders[$folder] ([IO.Path]::GetRelativePath($source,$file.FullName))
        if ($PSCmdlet.ShouldProcess($target,'Install')) {
            $null=New-Item -ItemType Directory -Force (Split-Path $target)
            if (Test-Path -LiteralPath $target) {
                Copy-Item -LiteralPath $target -Destination "$target.bak.$([guid]::NewGuid())"
            }
            Copy-Item -LiteralPath $file.FullName -Destination $target -Force
        }
    }
}
