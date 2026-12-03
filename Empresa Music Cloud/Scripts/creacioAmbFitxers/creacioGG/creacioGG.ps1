param(
    [Parameter(Mandatory=$true)]
    [string]$fitxer
)

$FitxerLog = "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\creacioAmbFitxers\creacioGG\logsGG\registre.log"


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

function Existeix-Grup {
    param(
        [string]$Nom
    )

    try {
        Get-ADGroup `
            -Filter "Name -eq '$Nom'" `
            -ErrorAction Stop

        return $true
    }
    catch {
        return $false
    }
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
                -Missatge "Grup '$Nom' creat correctament"
        }
        catch {

            Escriure-Log `
                -Tipus "ERR" `
                -Missatge "Error en crear el grup '$Nom'"
        }
    }
    else {

        Escriure-Log `
            -Tipus "WARN" `
            -Missatge "El grup '$Nom' ja existeix"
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
        -Missatge "No s'ha pogut llegir el fitxer CSV '$fitxer'"
}