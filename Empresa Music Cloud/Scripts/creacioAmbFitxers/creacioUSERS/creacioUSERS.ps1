param(
    [Parameter(Mandatory=$true)]
    [string]$fitxer
)

$FitxerLog = "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\creacioAmbFitxers\creacioUSERS\logsUSERS\registre.log"

Import-Module "C:\Users\Administrador\ASIX-2026.27\Empresa Music Cloud\Scripts\Moduls\Logs\log.psm1" -DisableNameChecking -Force

function Existeix-Usuari {
    param(
        [string]$SamAccountName
    )

    try {
        Get-ADUser `
            -Identity $SamAccountName `
            -ErrorAction Stop

        return $true
    }
    catch {
        return $false
    }
}

function Verificar-Columnes {
    param(
        [string]$Fitxer
    )

    $ColumnesCorrectes = @("Nom", "Cognom", "SamAccountName", "Ruta")
    $ColumnesCSV = (Get-Content $Fitxer -TotalCount 1).Split(';')

    if (Compare-Object $ColumnesCorrectes $ColumnesCSV -CaseSensitive) {
        Escriure-Log -Tipus "ERR" -Missatge "Les columnes del CSV no son correctes" -FitxerLog $FitxerLog
        exit
    }
}

function Crear-Usuari {
    param(
        [string]$Nom,
        [string]$Cognom,
        [string]$SamAccountName,
        [string]$Ruta
    )

    if (-not (Existeix-Usuari -SamAccountName $SamAccountName)) {

        try {

            $password = ConvertTo-SecureString "P@ssw0rd123" -AsPlainText -Force

            New-ADUser `
                -Name "$Nom $Cognom" `
                -SamAccountName $SamAccountName `
                -UserPrincipalName "$SamAccountName@musiccloud.local" `
                -Path $Ruta `
                -AccountPassword $password `
                -Enabled $true `
                -ChangePasswordAtLogon $true `
                -ErrorAction Stop

            Escriure-Log -Tipus "INFO" -Missatge "Usuari '$SamAccountName' creat correctament" -FitxerLog $FitxerLog
        }
        catch {

            Escriure-Log `
                -Tipus "ERR" `
                -Missatge "Error en crear l'usuari '$SamAccountName'"  `
                -FitxerLog $FitxerLog
        }
    }
    else {

        Escriure-Log `
            -Tipus "WARN" `
            -Missatge "L'usuari '$SamAccountName' ja existeix" `
            -FitxerLog $FitxerLog
    }
}

Verificar-Columnes -Fitxer $fitxer

Import-Csv $fitxer | ForEach-Object {

    Crear-Usuari `
        -Nom $_.Nom `
        -Cognom $_.Cognom `
        -SamAccountName $_.SamAccountName `
        -Ruta $_.Ruta
}