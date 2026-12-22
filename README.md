# OVERORDNET OVERSIGT

## Liste over gruppemedlemmer:

- Frida Lindbjerg Frederiksen - GitHub: Fridalindbjerg
- Ida My Laub - GitHub: MyLaub
- Linnea Mie Bækgaard - GitHub: LinneaBaekgaard

## Projektnavn og beskrivelse:

**Projektnavn:** Nordic Film - A movie database

**Projektbeskrivelse:** Filmdatabase fra admin view

## Screenshots af kørende frontend:

Ligger i mappen picturesOfFrontend: [picturesOfFrontend](docs/picturesOfFrontend/)

## Projektets formål og anvendelse:

Projektets formål er overordnet, at en admin på en filmdatabase kan se alt indhold, som brugerne også kan se. Ydermere kan admin opdatere, slette og tilføje nye film, roller, genre eller personer, som undervejs vil blive udgivet eller fjernet.

Et typisk brugsscenarie vil derfor være, at en ny film bliver udgivet. Denne skal selvfølgelig tilføjes til databasen. Ligeledes skal personer med deres specifikke roller i filmen også tilføjes. I nye film kan der være roller, som ikke før har fandtes, så de kan også oprettes.

Over tid kan film også blive trukket tilbage, derfor har vi også gjort det muligt, at man kan fjerne film fra databasen.

Til sidst vil det være nyttigt for admin at ændre navne, dødsdatoer, køn eller andet, hvilket vi har sørget for med en edit-knap.

# FRONTEND:

For at få frontenden til at virke er det udgangspunktet, at repositoryet er clonet på din lokale computer. Er dette ikke tilfældet clon da:

```
https://github.com/LinneaBaekgaard/web1eksamen.git
```

Når repositoryet er clonet, kan du derefter gennemføre disse skridt fra terminalen:

```
cd frontend
npm i
npm run dev
```

Du skulle nu kunne tilgå frontenden på en lokal url: http://localhost:5173

Sørg for at din backend kører på port 3000, ellers virker det ikke

## Oversigt over komponenter:

Alle vores komponenter ligger i `src/components/` og alle vores sider ligger i `src/pages/` hvori der er tilhørende undermapper med én side pr. mappe.

Vores router findes i `main.jsx`.

Farver og fonte findes i `index.css`.

I `App.jsx` ses layout med Header øverst, Main-tag med Outlet hvor den aktuelle side vises og Footer nederst.

## Komponentheiraki:

![Komponenthierarki](docs/komponenthierarki/komponent1.jpg)
![Komponenthierarki](docs/komponenthierarki/komponent2.jpg)

## Wireframes over alle sider:

I mappen `docs/` ses en undermappe [`wireframes/`](docs/wireframes/).

Herinde ligger to PDF’er - [`first_wireframes.pdf`](docs/wireframes/first_wireframes.pdf) og [`updated_wireframes.pdf`](docs/wireframes/updated_wireframes.pdf).

Dette er fordi vi i starten af vores projekt lavede en wireframe som vi senere henne i processen videreudviklede på. Så der er vedhæftet begge versioner, så vores proces ses fra start til færdigt resultat.

# BACKEND

For at få backenden til at virke er det udgangspunktet, at repositoryet er clonet på din lokale computer. Er dette ikke tilfældet clon da:

```
https://github.com/LinneaBaekgaard/web1eksamen.git
```

Når repositoryet er clonet, kan du derefter gennemføre disse 4 skridt fra terminalen:

1. `cd backend`
2. `npm i`
3. opret en `.env` ud fra `env.example` i roden af `backend/`-mappen med indholdet

   ```
   PGDATABASE=***dit-database-navn***
   PGPASSWORD=***dit-database-password***
   PGHOST=localhost
   PGUSER=postgres
   PGPORT=5432
   ```

4. `npm run dev`

Du skulle nu kunne bruge din backend. For at teste det, kan du lave en hurtig GET i bruno.

## Overordnet struktur af backenden:

Backenden er overordnet opdelt i mapper og derefter ift tabeller, hvor hver tabel er at finde i hver mappe undtagen models, som kun refererer til persons og movies:

- Routers
- Controllers
- Repositories
- Services
- Dtos
- models

Ydermere har vi mapperne og filerne - som ligger i roden:

- errorhandling
- public (indeholder fall back billeder til add-funktion)
- db.js
- index.js
- package-lock.json
- package.json
- .env
- .env.example

## Navngivning:

Vi har navngivet alle vores “endpoint/method”-funktioner med samme navnekonventioner: `getAll`, `getById`, `create`, `update`, `remove`. Alle andre funktioner, som ikke relaterer sig til netop dette, er navngivet efter det, deres indhold gør fx `validateMovie`.

## Pseudokode for service funktioner:

[Pseudokode](docs/pseudocode.md)

## API-beskrivelse:

### Endpoints for movies:

- `GET /movies?limit=&search=`
- `GET /movies/:id`
- `POST /movies`
- `PUT /movies/:id`
- `DELETE /movies/:id`

### Endpoints for cast_crew:

- `PUT /movies/:movie_id/persons/:person_id/roles/:role_id`
- `DELETE /movies/:movie_id/persons/:person_id/roles/:role_id`

### Endpoints for persons:

- `GET /persons?role=&limit=&search=`
- `GET /persons/:id`
- `POST /persons`
- `PUT /persons/:id`
- `DELETE /persons/:id`

### Endpoints for genres:

- `GET /genres`
- `GET /genres/:id`
- `POST /genres`
- `PUT /genres/:id`
- `DELETE /genres/:id`

### Endpoints for roles:

- `GET /roles`
- `GET /roles/:id`
- `POST /roles`
- `PUT /roles/:id`
- `DELETE /roles/:id`

# DATABASE

## Beskrivelse af lokal udgave af database

For at tilslutte en lokal udgave af databasen:

1. Opret en ny database med samme navn, som du skriver i din `.env`-fil. Sørg også for, at den er oprettet med den samme bruger, som står i din `.env`-fil
2. Åben .sqlfilen [SQL_DATABASE.sql](docs/SQL_DATABASE.sql)
3. kopier hele filen undtagen første og sidste linje (VIGTIGT)
4. Hvis du ikke kan se tabellerne lige med det samme, som du eventuelt refreshe din database.
5. Test at det virker ved at køre `SELECT * FROM movies` i dit query tool

## E/R Diagram

![E/R-diagram](docs/ER_diagram.png)
