# Prova 1: Verificar que l'script funciona i es creen correctament els usuaris

## He executat aquesta comanda:

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda

>Get-ADUser -Filter * -SearchBase "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local" -SearchScope Subtree | Select-Object Name, SamAccountName, Enabled, DistinguishedName

El resultat ha estat correcte ja que m'ha mostrat tots els usuaris i dins quines Ous estan. 

També he mirat els logs per verificar que s'han creat correctament.

# Prova 2: Verificar que l'script és idempotent

## Per verificar-ho, he tornat a executar l'script.

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSOK.csv"

## Per verificar-ho, he utilitzat la següent comanda

>Get-ADUser -Filter * -SearchBase "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local" -SearchScope Subtree | Select-Object Name, SamAccountName, Enabled, DistinguishedName

El resultat ha estat correcte ja que no s'han duplicat els usuaris, i els logs han sortit amb un WARN avisant que ja existeixen.

# Prova 3: Verificar que no es creen usuaris si la ruta de l'OU és incorrecta

## He modificat el csv de proves de USERS i he executat l'script.

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSNO.csv"

## Per verificar-ho, he mirat els logs.

El resultat ha estat l'esperat, es mostren logs ERR dient error en crear els usuaris i no es creen els usuaris.

## Prova v3.2:

> 2026-12-17 16:28:40 [ERR] Error en crear l'usuari 'mmarti'


# Prova 4: CSV amb una columna mal escrita

# Modifiquem el csv posant SamAccount i executem la següent comanda:

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSNO.csv"

## Per verificar-ho, he mirat els logs.

El resultat no ha estat l'esperat, ja que s'ha creat un usuari dels 7 que he provat i he de revisar l'script per posar mes verificacions.

# Prova 4.2: He modificat l'script i he tornat a fer la mateixa prova

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSNO.csv"

He revisat els logs, i en aquest cas m'ha mostrat que les columnes del CSV eren incorrectes i, per tant, no s'han creat els usuaris.

# Prova 5: CSV sense la columna Ruta

## He executat la següent comanda:

> Dins el directori creacioUSERES: .\creacioUSERS.ps1 -fitxer ".\dades\dadesUSERSNO.csv"

## Per verificar-ho, he mirat els logs i he revisat que no s'han creat els usuaris

Els logs mostra que les columnes del csv son incorrectes, i per tant, no ha pogut crear els usuaris

>Get-ADUser -Filter * -SearchBase "OU=Usuaris,OU=MusicCloud,DC=musiccloud,DC=local" -SearchScope Subtree | Select-Object Name, SamAccountName, Enabled, DistinguishedName

He executat aquesta comanda, i no m'ha mostrat cap usari.