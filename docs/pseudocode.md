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

- standard crud, behøver ikke forklarin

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

- sender id med som parameter
- sætter role med getById fra roles repo
- tjekker med if om role findes, hvis den ikke gør, så sender vi 404
- sætter isUsed med isRoleUsedInCastCrew fra castcrew repo
- tjekker med if. Hvis den bliver brugt, så smider vi 409
- returnerer remove fra roles repo med id
