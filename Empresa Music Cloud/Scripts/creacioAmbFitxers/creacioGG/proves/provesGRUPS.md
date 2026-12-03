# Prova 1: Verificar que l'script funciona i s'han creat correctament totes les OUs

## He executat aquesta comanda:

> Dins el directori creacioGG: .\creacioGG.ps1 -fitxer ".\dades\dadesGRUPSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda:

> Get-ADGroup -Filter * -SearchBase "OU=Grups,OU=MusicCloud,DC=musiccloud,DC=local"

El resultat ha estat que els grups ja existien. Pero revisant quins grups existeixen dins la OU, no em surt cap grup.

# Prova 1 v2: