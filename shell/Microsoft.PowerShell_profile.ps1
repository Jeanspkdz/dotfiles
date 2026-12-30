oh-my-posh init pwsh --config "$HOME\oh-my-posh\catppuccin_frappe.omp.json" | Invoke-Expression

fnm env --use-on-cd | Out-String | Invoke-Expression
