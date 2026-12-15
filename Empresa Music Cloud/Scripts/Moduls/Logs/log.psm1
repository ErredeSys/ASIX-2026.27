function Escriure-Log {
    param(
        [string]$Tipus,
        [string]$Missatge
    )

    $data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $text = "$data [$Tipus] $Missatge"
    
    switch ($Tipus) {
        "INFO" {
            Write-Information $text -InformationAction Continue
        }

        "WARN" {
            Write-Warning $text
        }

        "ERR" {
            Write-Error $text
        }
    }

    Add-Content -Path $FitxerLog -Value $text
}