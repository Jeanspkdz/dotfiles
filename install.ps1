[CmdletBinding(SupportsShouldProcess)]
param([string]$Root=$HOME)
$ErrorActionPreference='Stop'
$docs=[Environment]::GetFolderPath('MyDocuments')
$local=$env:LOCALAPPDATA
if ($Root -ne $HOME) {
    $docs="$Root/Documents"
    $local="$Root/AppData/Local"
}
$folders=@{
    herdr="$Root/.config/herdr-app"
    skills="$Root/.agents/skills"
    'oh-my-posh'="$Root/oh-my-posh"
    warp="$local/warp/Warp/config"
    shell="$docs/PowerShell"
}
foreach ($folder in $folders.Keys) {
    $source=Join-Path $PSScriptRoot $folder
    foreach ($file in Get-ChildItem $source -Recurse -File) {
        $target=Join-Path $folders[$folder] ([IO.Path]::GetRelativePath($source,$file.FullName))
        if ($PSCmdlet.ShouldProcess($target,'Instalar')) {
            $null=New-Item -ItemType Directory -Force (Split-Path $target)
            if (Test-Path -LiteralPath $target) {
                Copy-Item -LiteralPath $target -Destination "$target.bak.$([guid]::NewGuid())"
            }
            Copy-Item -LiteralPath $file.FullName -Destination $target -Force
        }
    }
}
