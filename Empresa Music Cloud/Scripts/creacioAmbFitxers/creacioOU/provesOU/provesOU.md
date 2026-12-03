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

# Prova 3: Verificar que si la ruta es incorrecte o no existeix, no es crein les OUs i registri els ERR logs.

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadesOUNO.csv"

## Per verificar-ho, he utilitzat les següents comandes:

> Get-ADOrganizationalUnit -Identity "OU=Incorrecte,OU=MusicClaude,DC=musiccloud,DC=local"
> Get-ADOrganizationalUnit -Identity "OU=Direccio,OU=Usuarios,OU=MusicCloud,DC=musiccloud,DC=local"

El resultat ha sigut un error ja que com la ruta era incorrecta, no s'ha creat cap OU. A més, he verificat que en el fitxer dels logs apareixen els ERR.

Aquest és l'error que ha mostrat al buscar qualsevol de les OUs que hem intentat crear abans:

    Get-ADOrganizationalUnit: No se encuentra el objeto de directorio.

# Prova 4: CSV amb una columna mal escrita

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadesOUNO.csv"

## Per verificar-ho, he mirat el fitxer dels logs i l'arbre de les OUs verificant que no ha pogut crear les OUs ja que la columna nom del csv està mal escrit.

> Get-ADOrganizationalUnit -Filter * -SearchBase "OU=MusicCloud,DC=musiccloud,DC=local" | Select-Object Name, DistinguishedName

El resultat han sigut varis logs ERR mostrant que no han pogut crear la OU ' '. Es mostra aquest error ja que no troba la columna nom ja que està mal escrita al csv. També he verificat que no s'han creat utilitzant la comanda.

# Prova 5: CSV sense la columna ruta

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadesOUNO.csv"

## Per verificar-ho, he mirat el fitxer dels logs i l'arbre de les OUs verificant que no ha pogut crear les OUs ja que la columna ruta no existeix en el csv.

Resultat esperat, es mostren els ERR logs i no es creen les OUs.

# Prova 6: Intentar executar l'script indicant la ruta del csv incorrecte

## He executat aquesta comanda:

> Dins el directori creacioOU: .\creacioOU.ps1 -fitxer ".\dades\dadessOUNO.csv"

## Per verificar-ho, he mirat l'error que surt al terminal i he verificat els logs.

El resultat en aquest cas no es el que esperava ja que no m'ha mostrat cap log ERR al fitxer dels logs. Per solucionar-ho, he modificat l'script fent un try catch, i en cas de que no trobi la ruta del fitxer, que guardi un log ERR.

## Prova 6 v2 amb l'script modificat

En aquest cas, quan he executat l'script ha registrat el log i no m'ha permès crear les OUs. El log que mostra és:

> 2026-12-03 15:46:28 [ERR] No s'ha pogut llegir el fitxer CSV '.\dades\dadessOUNO.csv'