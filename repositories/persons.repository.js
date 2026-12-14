import { pool } from "../db.js";

//Get all persons
export async function getAll() {
  const result = await pool.query("SELECT * FROM persons ORDER BY id");
  return result.rows;
}

//Get single person by ID
export async function getById(id) {
  const result = await pool.query(
    /* SQL */
    `SELECT persons.*, movies.id AS movie_id, movies.title, roles.id AS role_id, roles.name AS role, roles.image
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

//Create new person
export async function create(person) {
  const result = await pool.query(/* SQL */ `INSERT INTO persons (name, birth_date, death_date, description, gender, nationality, image) VALUES ($1, $2, $3, $4, $5, $6, $7) RETURNING *`, [
    person.name,
    person.birth_date,
    person.death_date,
    person.description,
    person.gender,
    person.nationality,
    person.image,
  ]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing person
export async function update(id, person) {
  const result = await pool.query(/* SQL */ `UPDATE persons SET name = $1, birth_date = $2, death_date = $3, description = $4, gender = $5, nationality = $6, image = $7 WHERE id = $8 RETURNING id`, [
    person.name,
    person.birth_date,
    person.death_date,
    person.description,
    person.gender,
    person.nationality,
    person.image,
    id,
  ]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}
