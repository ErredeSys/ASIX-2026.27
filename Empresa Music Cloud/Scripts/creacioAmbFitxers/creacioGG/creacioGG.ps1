param(
    [Parameter(Mandatory=$true)]
    [string]$fitxer
)

$FitxerLog = "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\creacioAmbFitxers\creacioGG\logsGG\registre.log"

Import-Module "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\Moduls\Logs\log.psm1" -DisableNameChecking -Force

function Existeix-Grup {
    param(
        [string]$Nom
    )

    if (Get-ADGroup -Filter "Name -eq '$Nom'") {
        return $true
    }

    return $false
}

function Crear-Grup {
    param(
        [string]$Nom,
        [string]$Ruta
    )

    if (-not (Existeix-Grup -Nom $Nom)) {

        try {
            New-ADGroup `
                -Name $Nom `
                -Path $Ruta `
                -GroupScope Global `
                -ErrorAction Stop

            Escriure-Log `
                -Tipus "INFO" `
                -Missatge "Grup '$Nom' creat correctament" `
                -FitxerLog $FitxerLog
        }
        catch {

            Escriure-Log `
                -Tipus "ERR" `
                -Missatge "Error en crear el grup '$Nom'" `
                -FitxerLog $FitxerLog
        }
    }
    else {

        Escriure-Log `
            -Tipus "WARN" `
            -Missatge "El grup '$Nom' ja existeix" `
            -FitxerLog $FitxerLog
    }
}

try {
    Import-Csv $fitxer | ForEach-Object {

    Crear-Grup `
        -Nom $_.Nom `
        -Ruta $_.Ruta
    }
}
catch {
    Escriure-Log `
        -Tipus "ERR" `
        -Missatge "No s'ha pogut llegir el fitxer CSV '$fitxer'" `
        -FitxerLog $FitxerLog
}