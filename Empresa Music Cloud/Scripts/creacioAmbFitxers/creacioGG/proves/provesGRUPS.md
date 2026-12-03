# Prova 1: Verificar que l'script funciona i s'han creat correctament totes les OUs

## He executat aquesta comanda:

> Dins el directori creacioGG: .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat ha estat que els grups ja existien. Pero revisant quins grups existeixen dins la OU, no em surt cap grup.

# Prova 1 v2: He tret el try i el catch de la funció Existeix-Grup i he revisat que faltava una \ a la ruta del fitxers logs.

## Comprovació

## He executat aquesta comanda:

> Dins el directori creacioGG: .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat ha estat correcta ja que m'ha mostrat els grups creats i no ha sortit cap error en els logs.

# Prova 2: Verificar que l'script és idenputent i si ja estan creats els grups, no les torna a crear de nou.

## He executat aquesta comanda:

> Dins el directori creacioGG: .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat ha estat correcta ja que no s'ha duplicat cap grup i s'han registrat tots els warnings al fitxer dels logs.
