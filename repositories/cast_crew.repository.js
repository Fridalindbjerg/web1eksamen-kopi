import { pool } from "../db.js";

export async function addCast_crew(movie_id, person_id, role_id) {
  const result = await pool.query(
    "INSERT INTO cast_crew (movie_id, person_id, role_id) VALUES ($1, $2, $3) returning *",
    [movie_id, person_id, role_id],
  );
  if (result.rowCount === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}

export async function removeCast_crew(movie_id, person_id, role_id) {
  const result = await pool.query(
    "DELETE FROM cast_crew WHERE movie_id = $1 and person_id = $2 and role_id = $3",
    [movie_id, person_id, role_id],
  );
  if (result.rowCount === 0) {
    return null;
  } else {
    return true;
  }
}

export async function getCast_crew(movie_id, person_id, role_id) {
  const result = await pool.query(
    "SELECT * FROM cast_crew WHERE movie_id = $1 and person_id = $2 and role_id = $3",
    [movie_id, person_id, role_id],
  );

  if (result.rowCount === 0) {
    return null;
  } else {
    return true;
  }
}
