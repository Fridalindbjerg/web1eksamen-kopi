import { pool } from "../db.js";

//Get all genres
export async function getAll() {
  const result = await pool.query("SELECT * FROM genres");
  return result.rows;
}

//Get single genre by ID
export async function getById(id) {
  const result = await pool.query("SELECT * FROM genres WHERE id =$1", [id]);

  if (result.rowCount === 0) {
    return null;
  }
  return result.rows[0];
}

//Create new genre
export async function create(genre) {
  const result = await pool.query("INSERT INTO genres (name) VALUES ($1) RETURNING *", [genre.name]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing genre
export async function update(id, genre) {
  const result = await pool.query("UPDATE genres SET name = $1 WHERE id = $2 RETURNING id", [genre.name, id]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Delete single genre by ID
export async function remove(id) {
  const result = await pool.query("DELETE FROM genres WHERE id = $1", [id]);
  return result.rowCount > 0;
}

// C
export async function getByName(name) {
  const result = await pool.query("SELECT * FROM genres WHERE name ILIKE $1", [name]);

  if (result.rowCount === 0) {
    return null;
  }
  return true;
}
