## CAST_CREW

addCast_crew:

- tager movie_id, person_id og role_id som parametre
- pakker de tre ting ind som body
- parser med dto for at sikre, at det er den rigtige data, som er kommet ind
- kalder validateCast_crew med det parsede data (se forklaring af funktion længere nede)
- sætter doesExist med getCast_crew fra repo med const
- if sætning, som smider 409, hvis kombinationen allerede findes, så man ikke kan oprette
- sætter result med addCast_crew fra repo med const
- returnerer result

RemoveCast_crew:

- tager movie_id, person_id og role_id som parametre
- pakker de tre ting ind som body
- parser med dto for at sikre, at det er den rigtige data, som er kommet ind
- kalder validateCast_crew med det parsede data (se forklaring af funktion længere nede)
- sætter result med removeCast_crew fra repo med const
- tjekker med if sætning, at hvis kombination ikke findes, smider vi 404
- returnerer result

ValidateCast_crew:

- tager movie_id, person_id og role_id som parametre
- sætter movie med getById, som får movie_id fra movies repo
- tjekker med if sætning om film findes: hvis ikke, smider vi 404
- sætter person med getById, som får person_id fra persons repo
- tjekker med if sætning om person findes: hvis ikke, smider vi 404
- sætter movie med getById, som får role_id fra roles repo
- tjekker med if sætning om role findes: hvis ikke, smider vi 404

## MOVIES

getAll:

- sender limit med som parameter
- tjekker med if sætning - hvis limit er undefined, så returerer vi bare getAll med movies repo
- laver limit om til et tal med const limitNumber
- tjekker med if om limitNumber er et helt tal, hvis ikke: smider vi 400
- tjekket med if om limitNumber er over 1, ellers smuider vi 400
- returnerer alle film med getAll fra movies repo med limitNumber

search:

- sender searchQuery med som parametre
- sørger for at fjerne mellemrum før og efter med .trim()
- med if: hvis searchQuery er tom, så smider vi 400
- ellers returnerer vi search fra movies repo med searchQuery

getById:

- standard crud, behøver ikke forklaring

validateMovie:

- sender movieData og id med som parametre
- tjekker med if, ved at lave release_date til en dato, og sammenligner med i dag: Date(), at release date ikke er i fremtiden
- sætter genre med getById fra genres repo med genre_id
- tjekker med if, at hvis den ikke eksistere, så smider vi en 404
- sætter duplicate med findDuplicate fra movies repo med moviedata og id
- tjekker at hvis en duplicant findes, så smider vi 409

create:

- sender body med som parameter
- parser for at sikre, at det er det rigtige data, som kommer ind
- kalder vores validateMovie med vores nye parsede data
- sætter vores nye film med create i movies repo med vores parsede data
- returnerer vores movieModel med vores nye film, for at den kommer ud på den rigtige måde

update:

- sender id og body med som parametre
- tjekker at id'et findes
- parser vores body, så vi ved, det er det rigtige data og sætter da newMovieData
- kalder ValidateMovie med vores parsede data og id
- sætter vores film med update fra movies repo me vores id og parsede data
- tjekker med if, at hvis filmen ikke findes smider vi en 404
- returnerer vores movieModel med vores movie

## GENRES

getById:

- standard crud, behøver ikke forklaring

create:

- sender body med som parameter
- sætter doesExist med getByName med vores parsede name fra genres repo
- tjekker med if: hvis den findes sender vi 409
- sætter den som newGenre og bruger create fra genres repo med vores parsede data
- returnere vores nye genre

update:

- standard crud, behøver ikke forklaring

remove:

- sender id med som parameter
- sætter genre med getById fra genres repo
- tjekker med if om genre findes, hvis den ikke gør, så sender vi 404
- sætter isUsed med isGenreUsedInMovies fra movies repo
- tjekker med if. Hvis den bliver brugt, så smider vi 409
- returnerer remove fra genres repo med id

## ROLES

getAll:

- standard crud, behøver ikke forklaring

getbyId:

- standard crud, behøver ikke forklaring

create:

- se forklaring i movies create

update:

- se forklaring i movies update

remove:

- se forklaring i genres update

## Pseudokode for genres.service.js

Get genre by id: (Standard CRUD, behøver ikke forklaring)

- Beder vores repository om at hente genren med det specifikke id.
- Hvis den ikke findes, send 404 fejl.
- Ellers returner data.

Create new genre / create:

- Først parser vi med vores genreDto for at tjekke om body er udfyldt korrekt.
  Hvis body ikke er gyldig, kører resten af funktionen ikke.
  Hvis body er gyldig, er newGenreData vores nye godkendte data.
- Derefter spørger vi vores repo, om vi allerede har en genre med dette navn.
- Hvis genrenavnet allerede eksisterer i databasen, bruger vi statuskode 409 og en tilhørende fejlmeddelelse.
- Til slut opretter vi den nye genre i databasen, med det data zod har godkendt.
- Vi returner de nye rækker

Update existing genre:

- Tjekker om der allerede er en anden genre med namme navn som det nyindtastede. Hvis ja, så kast 409.
- Update genren i vores repository.
- Hvis genren slet ikke findes pr. id, kast 404.
- Returner den opdaterede genre.

Delete exsisting genre:

- Standard CRUD, behøver ikke forklaring

---

## Pseudokode for persons.service.js

Get all persons:

- Da vi skal kunne filtrere personer baseret på deres rolle samt have muligheden for kun at hente x antal personer, sender vi role og limit med som parameter.

- Først opretter vi en tom variabel: let limitNumber.
- Derefter siger vi: hvis der står ?limit= i URL'en, så skal den tjekkes og hvis ikke, så skal limitNumber forblive undefined og dermed ikke begrænse antallet.

- Hvis limit ikke er undefined, konverterer vi limit fra string til number.
- Hvis number ikke er et helt tal (afviser fx "abc" og "2.5") smider vi en status 400 og tilhørende fejlmeddelelse.
- Hvis number er 0 eller et negativt tal, smider vi en status 400 og tilhørende fejlmeddelelse.

- Hvis role er "crew" henter vi alle crew-"medlemmer" i vores repository.
- Hvis role er en anden rolle, end crew (?role=XYZ) henter vi personer med den specifikke rolle, i vores repository.
- Hvis role er undefined, returnerer vi alle personer (medmindre vi har sat en limit selvfølgelig).

Get person by id:

- Standard CRUD
- Da vi på personens side gerne vil have en liste over film, personen er medvirkende i, skal vi bruge vores PersonModel.
- Da databasen returnerer én række pr. film, bruger vi vores PersonModel til at samle rækkerne af film til et array, så vi kan vise dem som en samlet liste.

Validate Person:

- Hjælpefunktion til at tjekke om datoerne for fødselsdag og dødsdag er gyldige.
- Hvis den indtastede fødselsdato er senere end dags dato, så kastes en HTTPError med status 400 og tilhørende fejlmeddelelse.
- Samme gør sig gældende for dødsdato.
- Hvis begge datoer findes, og dødsdatoen er mindre end eller lig med fødselsdatoen, så kastes status 400 og tilhørende fejlmeddelelse.
- funktionen køres i Create og Update.

Search (funktion til search queries for personer, filtreret efter rolle):

- Vi bruger trim til at fjerne eventuelle mellemrum før og efter søgeord.
- Hvis searchQuery er tom, kastes status 400 med tilhørende fejlbesked.
- Hvis role er "crew" henter vi alle crew-medlemmer, der matcher søgeordet.
- Hvis role er en anden rolle, end crew (?role=XYZ) henter vi personer med den specifikke rolle, der matcher søgeordet.

Create new person:

- Standard CRUD
- Vi bruger samme PersonModel som beskrevet i Get person by id.
- Vi bruger validatePerson funktion.

Update person:

- Standard CRUD
- Med PersonModel og validatePerson

Remove person by id:

- Tjekker om personen eksisterer - ellers kast fejl 404.
- Tjek om personen er medvirkende i en film (i vores cast_crew repository) - hvis personen bliver brugt i cast_crew, kan vedkommende ikke slettes og derfor kaster vi en status 409.
- Hvis begge tjek er godkendt, bliver person slettet.
