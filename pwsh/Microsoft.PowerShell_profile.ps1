# Autocompletion
Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete
Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption -PredictionSource History
# Aliases
function Get-AllChildItem() {
    Get-ChildItem -Force
}

Set-Alias -Name ll -Value Get-AllChildItem

oh-my-posh init pwsh --config "D:\Projects\dotfiles\pwsh\spaceship.omp.json" | Invoke-Expression