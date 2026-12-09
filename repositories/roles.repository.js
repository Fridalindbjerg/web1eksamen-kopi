import { pool } from "../db.js";
import * as castCrewRepository from "../repositories/cast_crew.repository.js";

//Get all roles
export async function getAll() {
  const result = await pool.query("SELECT * FROM roles");
  return result.rows;
}

//Get single role by ID
export async function getById(id) {
  const result = await pool.query("SELECT * FROM roles WHERE id = $1", [id]);

  if (result.rowCount === 0) {
    return null;
  }
  return result.rows[0];
}

//Create new role
export async function create(role) {
  const result = await pool.query(
    "INSERT INTO roles (name) VALUES ($1) RETURNING *",
    [role.name]
  );
    if (result.rowCount === 0) return null;
    const updatedId = result.rows[0].id;

    return result.rows[0];
}

//Update existing role
export async function update(id, role) {
  const result = await pool.query(
    "UPDATE roles SET name = $1 WHERE id = $2 RETURNING *",
    [role.name, id]
  );
  if (result.rowCount === 0) return null;
    const updatedId = result.rows[0].id;
return result.rows[0];
}

export async function remove(id) {
  const result = await pool.query(
    "DELETE FROM roles WHERE id = $1 RETURNING *",
    [id]
  );
  return result.rows[0] ?? null;
}

export async function getByName(name) {
  const result = await pool.query("SELECT * FROM roles WHERE name ILIKE $1", [name]);
  return result.rows[0] ?? null;
}