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

# Prova 3: Ruta incorrecta en el csv

## He executat aquesta comanda:

> .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSNO.csv"

## Per verificar-ho, he revisat el fitxer de logs i he mirat que no s'hagi creat el grup utiltzant:

> Get-ADGroup -Identity GGerror

El resultat ha estat aquest:

> Get-ADGroup: No se puede encontrar un objeto con la identidad 'GGerror' en 'DC=musiccloud,DC=local'. 

I he pogut verificar que s'ha registrat un log ERR on diu que no s'ha pogut crear el grup.

# Prova 4: Fitxer CSV inexistent

## He executat aquesta comanda:

> .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSinexistent.csv"

## Per verificar-ho, he revisat el log i l'error que m'ha mostrat el terminal. 

Error: No s'ha pogut llegir el fitxer CSV '.\dades\dadesGRUPSinexistent.csv'

# Prova 5: CSV mal format

## He modificat el csv dadesgrupsno i he executat:

> .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSNO.csv"

## Per verificar-ho, he revisat el log i l'error que m'ha mostrat el terminal. 

Error: [ERR] No s'ha pogut llegir el fitxer CSV '.\dades\dadesGRUPSNO.csv'