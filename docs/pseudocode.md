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

---------------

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









