# Prova 1: Verificar que l'script funciona i s'han creat correctament totes les OUs

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadesOUOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADOrganizationalUnit -Filter * -SearchBase "OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat ha estat correcta i m'ha mostrat totes les OU correctament creades. També he verificat el fitxer dels logs que informés de tot el que ha passat. M'han sortit alguns INFOs amb la creació de les OU i algun WARN avisant de que hi havia alguna OU creada anteriorment.

# Prova 2: Verificar que l'script és idenputent i si ja estan creades les OUs, no les torna a crear de nou.

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadesOUOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADOrganizationalUnit -Filter * -SearchBase "OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat ha estat correcta ja que no s'ha duplicat cap OU i s'han registrat tots els warnings al fitxer dels logs.