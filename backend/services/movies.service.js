import * as moviesRepository from "../repositories/movies.repository.js";
import * as genresRepository from "../repositories/genres.repository.js";
import { MovieDto } from "../dtos/movies.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import MovieModel from "../models/movies.model.js";

// Get all movies
// limit kommer fra controlleren (req.query.limit) og er altid en tekst (da en url linje altid er en string), fx "?limit=6", eller undefined.
export async function getAll(limit) {
  //her siger vi: hvis der ikke er nogen limit, så hent alle film.

  if (limit === undefined) return moviesRepository.getAll();

  // her laver vi limit om til et tal istedet for en sting, så vi kan tjekke om det er et helt tal og ikke fx "abc" eller "2.5"
  const limitNumber = Number(limit);

  // I den første if sætning her siger vi: tjek om limit er et helt tal. hvis ikke så smid en status 400 og en fejlbesked.
  if (!Number.isInteger(limitNumber)) {
    throw new HTTPError(400, "Limit must be a whole number");
  }

  // her siger vi at limit ikke må være under 1 fx 0.
  // ?limit=0 ville give en tom liste
  // hvis man ingen limit vil have, så skal man bare ikke skrive ?limit=... i url'en. ( if (limit === undefined) return moviesRepository.getAll();)
  if (limitNumber < 1) {
    throw new HTTPError(400, "Limit must be at least 1");
  }

  return moviesRepository.getAll(limitNumber);
}

export async function search(searchQuery) {
  // trim() fjerner mellemrum før og efter, fx "  starwars " → "starwars"
  searchQuery = searchQuery.trim();

  if (searchQuery === "") {
    throw new HTTPError(400, "Search cannot be empty");
  }

  return moviesRepository.search(searchQuery);
}

// Get single movie by id
export async function getById(id) {
  const movie = await moviesRepository.getById(id);

  if (!movie) throw new HTTPError(404, "Movie does not exist");

  return new MovieModel(movie);
}

// Validation function
// Tjekker alle forretningsregler for en film.
// async, fordi genre-tjekket spørger databasen.
async function validateMovie(movieData, id) {
  // tjekker udgivelsesdato
  if (new Date(movieData.release_date) > new Date()) {
    throw new HTTPError(400, "Release date cannot be in the future");
  }

  // tjekker at genren findes
  const genre = await genresRepository.getById(movieData.genre_id);
  if (!genre) {
    throw new HTTPError(404, "Genre not found");
  }

  // Tjekker om film med samme værdier allerede findes
  const duplicate = await moviesRepository.findDuplicate(movieData, id);
  if (duplicate) {
    throw new HTTPError(
      409,
      "A movie with exactly the same data already exists",
      "Change at least one field",
    );
  }
}

// Create new movie
export async function create(body) {
  // 1. Zod tjekker typer og format
  const newMovieData = MovieDto.parse(body);

  // 2. Servicen tjekker forretningsreglerne
  await validateMovie(newMovieData);

  // 3. Repository gemmer i databasen
  const newMovie = await moviesRepository.create(newMovieData);
  return new MovieModel(newMovie);
}

// Update existing movie
export async function update(id, body) {
  await getById(id); // tjekker om id findes
  const newMovieData = MovieDto.parse(body);

  await validateMovie(newMovieData, id);

  const movie = await moviesRepository.update(id, newMovieData);

  if (!movie) throw new HTTPError(404, "Movie does not exist");
  return new MovieModel(movie);
}

//Delete single movie by ID
export async function remove(id) {
  const deleted = await moviesRepository.remove(id);

  if (!deleted)
    throw new HTTPError(
      404,
      `Nothing was deleted. No movie found with id ${id}`,
    );
  return deleted;
}
