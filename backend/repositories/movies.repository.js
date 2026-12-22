import { pool } from "../db.js";

//Get all movies
//implementeret limit. fra vores controller.
// feks fx /movies?limit=6.
// hvis limit ikke er sat, vil den returnere alle film.
export async function getAll(limit) {
  const result = await pool.query(
    /* SQL */ `

     SELECT movies.id, movies.title, movies.runtime, movies.release_date, movies.image, movies.description,
      genres.name AS genre,
      persons.name AS director
    FROM movies
    JOIN genres ON genres.id = movies.genre_id
    LEFT JOIN cast_crew ON cast_crew.movie_id = movies.id
    AND cast_crew.role_id = (SELECT id FROM roles WHERE name = 'director')
    LEFT JOIN persons ON persons.id = cast_crew.person_id
    ORDER BY movies.id

    --her skriver vi limit ind som parameter.
    --$1 er en placeholder for limit. værdien står i arrayet nedenfor, og databasen sætter den ind på $1's plads


    LIMIT $1


    `,
    [limit ?? null],
  );
  // her siger vi: [limit ?? null]. ?? betyder at hvis limit er undefined, så sæt den til null.
  // dette gør vi fordi at sql ikke kender undefined.
  // så hvis limit er null, vil sql ignorere limit og returnere alle rækker.
  return result.rows;
}

// Search movies by title
// SearchQuery kommer fra servicen og er trimmet derinde
export async function search(searchQuery) {
  const result = await pool.query(
    /* SQL */
    `SELECT movies.id, movies.title, movies.runtime, movies.release_date, movies.image, movies.description, 
    genres.name AS genre, 
    persons.name AS director 
    FROM movies JOIN genres ON genres.id = movies.genre_id 
    LEFT JOIN cast_crew ON cast_crew.movie_id = movies.id 
    AND cast_crew.role_id = (SELECT id FROM roles WHERE name = 'director') 
    LEFT JOIN persons ON persons.id = cast_crew.person_id 

    --finder kun film hvor titlen indeholder søgeordet
    --$1 er placeholder for søgeordet
    WHERE movies.title ILIKE $1 
    ORDER BY movies.title`,
    [`%${searchQuery}%`],
  );
  return result.rows;
}

//Get single movie by ID
export async function getById(id) {
  const result = await pool.query(
    /* SQL */ `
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
  const result = await pool.query(
    /* SQL */
    `INSERT INTO movies (title, genre_id, runtime, release_date, image, description) VALUES ($1, $2, $3, $4, $5, $6) RETURNING *`,
    [
      movie.title,
      movie.genre_id,
      movie.runtime,
      movie.release_date,
      movie.image,
      movie.description,
    ],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Update existing movie
export async function update(id, movie) {
  const result = await pool.query(
    /* SQL */
    `UPDATE movies SET title = $1, genre_id = $2, runtime = $3, release_date = $4, image = $5, description = $6 WHERE id = $7 RETURNING id`,
    [
      movie.title,
      movie.genre_id,
      movie.runtime,
      movie.release_date,
      movie.image,
      movie.description,
      id,
    ],
  );
  if (result.rowCount === 0) return null;
  const updatedId = result.rows[0].id;
  return getById(updatedId);
}

//Delete single movie by ID
export async function remove(id) {
  const result = await pool.query(
    /* SQL */ `DELETE FROM movies WHERE id = $1`,
    [id],
  );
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
    [
      movie.title,
      movie.genre_id,
      movie.runtime,
      movie.release_date,
      movie.image,
      movie.description,
      id,
    ],
  );

  if (result.rowCount === 0) return null;
  return result.rows[0];
}

export async function isGenreUsedInMovies(genreId) {
  const result = await pool.query(
    "SELECT 1 FROM movies WHERE genre_id = $1 LIMIT 1",
    [genreId],
  );
  return result.rowCount > 0;
}
