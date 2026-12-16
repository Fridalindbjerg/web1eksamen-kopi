import { pool } from "../db.js";
import MovieModel from "../models/movies.model.js";

//Get all movies
//  SELECT movies.id, movies.title, movies.runtime, movies.release_date,
//   genres.name AS genre,
//   persons.name as director
//   FROM movies
//     JOIN cast_crew on movies.id = cast_crew.movie_id
//   JOIN genres ON movies.genre_id = genres.id
//   JOIN persons ON persons.id = cast_crew.person_id
//   JOIN roles ON roles.id = cast_crew.role_id WHERE roles.name = 'Director'
//   ORDER BY movies.id
export async function getAll() {
  const result = await pool.query(/* SQL */ `

     SELECT movies.id, movies.title, movies.runtime, movies.release_date, movies.image, movies.description,
      genres.name AS genre,
      persons.name AS director
    FROM movies
    JOIN genres ON genres.id = movies.genre_id
    LEFT JOIN cast_crew ON cast_crew.movie_id = movies.id
      AND cast_crew.role_id = (SELECT id FROM roles WHERE name = 'director')
    LEFT JOIN persons ON persons.id = cast_crew.person_id
    ORDER BY movies.id 
  `);
  return result.rows;
}

//Get single movie by ID
export async function getById(id) {
  const result = await pool.query(
    /* SQL */
    `
       SELECT movies.id, movies.title, movies.runtime, movies.release_date, movies.image, movies.description,
    persons.id AS person_id, persons.name AS name, persons.image AS person_image,
    genres.id AS genre_id, genres.name AS genre,
    roles.id AS role_id, roles.name AS role
    FROM movies
    LEFT JOIN cast_crew ON movies.id = cast_crew.movie_id
    JOIN genres ON movies.genre_id = genres.id
    LEFT JOIN persons ON persons.id = cast_crew.person_id
    LEFT JOIN roles ON roles.id = cast_crew.role_id
    WHERE movies.id = $1
    ORDER BY roles.id, persons.name

  `,
    [id],
  );

  if (result.rowCount === 0) {
    return null;
  }
  return result.rows;
}

//Create new movie
export async function create(movie) {
  const result = await pool.query(/* SQL */ `INSERT INTO movies (title, genre_id, runtime, release_date, image, description) VALUES ($1, $2, $3, $4, $5, $6) RETURNING *`, [
    movie.title,
    movie.genre_id,
    movie.runtime,
    movie.release_date,
    movie.image,
    movie.description,
  ]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing movie
export async function update(id, movie) {
  const result = await pool.query(/* SQL */ `UPDATE movies SET title = $1, genre_id = $2, runtime = $3, release_date = $4, image = $5, description = $6 WHERE id = $7 RETURNING id`, [
    movie.title,
    movie.genre_id,
    movie.runtime,
    movie.release_date,
    movie.image,
    movie.description,
    id,
  ]);
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Delete single movie by ID
export async function remove(id) {
  const result = await pool.query("DELETE FROM movies WHERE id = $1", [id]);
  return result.rowCount > 0;
}

// Duplicate chaeck
// IS NOT DISTINCT FROM svarer til et = men hvor to NULLs er ens
// IS DISTINCT FROM svarer til <> men behandler NULL som en almindelig værdi (så ingen film bliver skippet i create).
export async function findDuplicate(movie, id) {
  const result = await pool.query(
    /* SQL */ `
    SELECT id FROM movies WHERE title = $1 
    AND genre_id = $2 
    AND runtime = $3 
    AND release_date = $4 
    AND image IS NOT DISTINCT FROM $5
    AND description IS NOT DISTINCT FROM $6
       AND id IS DISTINCT FROM $7
  `,
    [movie.title, movie.genre_id, movie.runtime, movie.release_date, movie.image, movie.description, id],
  );

  if (result.rowCount === 0) return null;
  return result.rows[0];
}
