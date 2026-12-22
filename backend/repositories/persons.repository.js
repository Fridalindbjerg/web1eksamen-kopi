import { pool } from "../db.js";

//Get all persons
export async function getAll(limit) {
  const result = await pool.query(
    /* SQL */
    `SELECT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image,
       EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age
     FROM persons
     ORDER BY persons.id
     LIMIT $1 
     `,
    [limit ?? null],
  );
  return result.rows;
}

//Get single person by ID
export async function getById(id) {
  // extract udregner alderen på personen. Hvis personen er død, udregnes der til dødsdatoen. ::indt konverterer resultatet til et heltal.
  const result = await pool.query(
    /* SQL */
    `SELECT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image,
       EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age,
       movies.id AS movie_id, movies.title, roles.id AS role_id, roles.name AS role
     FROM persons
     LEFT JOIN cast_crew ON cast_crew.person_id = persons.id
     LEFT JOIN movies ON movies.id = cast_crew.movie_id
     LEFT JOIN roles ON roles.id = cast_crew.role_id
     WHERE persons.id = $1
     ORDER BY movies.release_date`,
    [id],
  );
  if (result.rowCount === 0) return null;
  return result.rows;
}

//til filtrering af personer baseret på deres rolle BRUGES FEKS PÅ FORSIDEN I "ALL ACTORS" OG ALL DIRECTORS SECTIONER
//Get persons with a specific role (fx "actor" eller "director")
// implementeret limit
export async function getByRole(role, limit) {
  const result = await pool.query(
    /* SQL */
    `SELECT DISTINCT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image,
       EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age
     FROM persons
     JOIN cast_crew ON cast_crew.person_id = persons.id
     JOIN roles ON roles.id = cast_crew.role_id
     WHERE roles.name = $1
     ORDER BY persons.id
     LIMIT $2`,
    [role, limit ?? null],
  );
  return result.rows;
}

// Search persons med specifikke roller (actor eller director) ved navn
// DISTINCT: Fjerner rækker der er ens - så person kun kommer 1 gang.
// order by person.name = alfabetisk sortering frem for id.
export async function searchByRole(searchQuery, role) {
  const result = await pool.query(
    /* SQL */
    `SELECT DISTINCT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image, 
    EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age
    FROM persons
     JOIN cast_crew ON cast_crew.person_id = persons.id
     JOIN roles ON roles.id = cast_crew.role_id
     WHERE roles.name = $1
     AND persons.name ILIKE $2
     ORDER BY persons.name`,
    [role, `%${searchQuery}%`],
  );
  return result.rows;
}

// Search i crew (alle roller undtagen actor og director) med navn
export async function searchCrew(searchQuery) {
  const result = await pool.query(
    /* SQL */
    `SELECT DISTINCT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image, 
    EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age
    FROM persons
    JOIN cast_crew ON cast_crew.person_id = persons.id
    JOIN roles ON roles.id = cast_crew.role_id
    WHERE roles.name NOT IN ('actor', 'director')
    AND persons.name ILIKE $1
    ORDER BY persons.name`,
    [`%${searchQuery}%`],
  );
  return result.rows;
}

export async function getCrew(limit) {
  const result = await pool.query(
    /* SQL */
    `--vi bruger DISTINCT fordi en person kan have samme rolle i flere film og ellers ville komme med flere gange
    SELECT DISTINCT persons.id, persons.name, persons.birth_date, persons.death_date, persons.description, persons.gender, persons.nationality, persons.image,
       EXTRACT(YEAR FROM age(COALESCE(persons.death_date, CURRENT_DATE), persons.birth_date))::int AS age
     FROM persons
     JOIN cast_crew ON cast_crew.person_id = persons.id
     JOIN roles ON roles.id = cast_crew.role_id
     WHERE roles.name NOT IN ('actor', 'director')
     ORDER BY persons.id
     LIMIT $1`,
    [limit ?? null],
  );
  return result.rows;
}

//Create new person
export async function create(person) {
  // extract udregner alderen på personen. Hvis personen er død, udregnes der til dødsdatoen. ::indt konverterer resultatet til et heltal.

  const result = await pool.query(
    /* SQL */ `INSERT INTO persons (name, birth_date, death_date, description, gender, nationality, image) VALUES ($1, $2, $3, $4, $5, $6, $7) RETURNING *`,
    [
      person.name,
      person.birth_date,
      person.death_date,
      person.description,
      person.gender,
      person.nationality,
      person.image,
    ],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing person
export async function update(id, person) {
  const result = await pool.query(
    /* SQL */ `UPDATE persons SET name = $1, birth_date = $2, death_date = $3, description = $4, gender = $5, nationality = $6, image = $7 WHERE id = $8 RETURNING id`,
    [
      person.name,
      person.birth_date,
      person.death_date,
      person.description,
      person.gender,
      person.nationality,
      person.image,
      id,
    ],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

// Delete existing person
export async function remove(id) {
  const result = await pool.query(
    /* SQL */ `DELETE FROM persons WHERE id = $1`,
    [id],
  );
  return result.rowCount > 0;
}
