function Escriure-Log {
    param(
        [string]$Tipus,
        [string]$Missatge,
        [string]$FitxerLog
    )

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $text = "$data [$Tipus] $Missatge"
    
    Add-Content -Path "$FitxerLog" -Value $text
}

Export-ModuleMember -Function Escriure-Log
