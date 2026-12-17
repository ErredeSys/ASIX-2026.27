#Crear múltiples OU dins de la ruta especificada, sense crear-ne que ja existeixin.

param(
    [Parameter(Mandatory=$true)]
    [string]$fitxer
)

$FitxerLog = "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\creacioAmbFitxers\creacioOU\logsOU\registre.log"

Import-Module "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\Moduls\Logs\log.psm1" -DisableNameChecking -Force

Escriure-Log -Tipus "INFO" -Missatge "Inici de l'execucio de l'script de creació d'OU" -FitxerLog "$FitxerLog"

function Existeix-OU {
    param(
        [string]$nom,
        [string]$ruta
    )

    try {
        Get-ADOrganizationalUnit `
            -Identity "OU=$nom,$ruta" `
            -ErrorAction Stop

        return $true
    }
    catch {
        return $false
    }
}

function Crear-OU {
    param(
        [string]$nom,
        [string]$ruta
    )

    if (-not (Existeix-OU -nom $nom -ruta $ruta)) {

        try {
            New-ADOrganizationalUnit -Name $nom -Path $ruta -ErrorAction Stop

            Escriure-Log `
                -Tipus "INFO" `
                -Missatge "OU '$nom' creada correctament a '$ruta'" `
                -FitxerLog "$FitxerLog"
        }
        catch {
            Escriure-Log `
                -Tipus "ERR" `
                -Missatge "Error en crear l'OU '$nom'" `
                -FitxerLog "$FitxerLog"
        }
    }
    else {

        Escriure-Log `
            -Tipus "WARN" `
            -Missatge "L'OU '$nom' ja existeix" `
            -FitxerLog "$FitxerLog"
    }
}

try {
    Import-Csv $fitxer -ErrorAction Stop | ForEach-Object {

        Crear-OU `
            -nom $_.Nom `
            -ruta $_.Ruta
    }
}
catch {
    Escriure-Log `
        -Tipus "ERR" `
        -Missatge "No s'ha pogut llegir el fitxer CSV '$fitxer'" `
        -FitxerLog "$FitxerLog"
}

Escriure-Log -Tipus "INFO" -Missatge "Final de l'execucio de l'script" -FitxerLog "$FitxerLog"