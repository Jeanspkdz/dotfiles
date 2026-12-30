# Dotfiles para Windows

Instala PowerShell 7, Oh My Posh, fnm, Herdr con módulos T3, Warp y Codex. Añade FiraCode Nerd Font y Cascadia Code PL. Cierra Herdr y Warp.

```powershell
git clone https://github.com/Jeanspkdz/dotfiles.git
cd dotfiles
pwsh -NoProfile -File ./install.ps1 -WhatIf
pwsh -NoProfile -File ./install.ps1
```

El instalador reemplaza los archivos de destino y guarda cada versión anterior junto al original con sufijo .bak y un identificador. Abre una terminal nueva al terminar.

- Herdr incluye atajos, fuente y distribución T3. shared.json solo contiene preferencias visuales para evitar publicar rutas de proyectos.
- PowerShell activa Catppuccin Frappé y fnm.
- Warp incluye Koi, pestañas verticales, zoom y tipografía.
- Las skills se instalan en ~/.agents/skills. Usa `$jpk-anki-vocabulary` para vocabulario y `$jpk-project-docs init` para iniciar la documentación de un proyecto. Para documentación existente usa `$jpk-project-docs adopt`.
- Para documentos Word, instala el plugin Documents desde Codex. Para conservar una copia local de la skill instalada puedes ejecutar desde PowerShell 7

```powershell
$skill = Get-ChildItem ~/.codex/plugins/cache/openai-primary-runtime/documents/*/skills/documents -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($skill) { Copy-Item $skill.FullName ~/.agents/skills/documents -Recurse -ErrorAction Stop }
```

Para compartir cambios copia los ajustes editados al repositorio, revisa git diff y haz commit y push. En otro equipo ejecuta git pull --ff-only y vuelve a ejecutar el instalador.
