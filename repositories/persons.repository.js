import { pool } from "../db.js";

//Get all persons
export async function getAll() {
  const result = await pool.query("SELECT * FROM persons");
  return result.rows;
}

//Get single person by ID
export async function getById(id) {
  const result = await pool.query("SELECT * FROM persons WHERE id =$1", [id]);

  if (result.rowCount === 0) {
    return null;
  }
  return result.rows[0];
}

//Create new person
export async function create(person) {
  const result = await pool.query(
    "INSERT INTO persons (name, birth_date, death_date, description, gender, nationality) VALUES ($1, $2, $3, $4, $5, $6) RETURNING *",
    [ person.name, person.birth_date, person.death_date, person.description, person.gender, person.nationality ],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing person
export async function update(id, person) {
  const result = await pool.query(
    "UPDATE persons SET name = $1, birth_date = $2, death_date = $3, description = $4, gender = $5, nationality = $6 WHERE id = $7 RETURNING id",
    [person.name, person.birth_date, person.death_date, person.description, person.gender, person.nationality, id],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}