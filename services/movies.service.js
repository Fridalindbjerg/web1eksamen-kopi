import * as moviesRepository from "../repositories/movies.repository.js";
import * as genresRepository from "../repositories/genres.repository.js";
import { MovieDto } from "../dtos/movies.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import MovieModel from "../models/movies.model.js";

export async function getById(id) {
  const movie = await moviesRepository.getById(id);

  if (!movie) throw new HTTPError(404, "Movie does not exist");

  return new MovieModel(movie);
}

// Tjekker alle forretningsregler for en film.
// async, fordi genre-tjekket spørger databasen.
async function validateMovie(movieData) {
  if (new Date(movieData.release_date) > new Date()) {
    throw new HTTPError(400, "Release date cannot be in the future");
  }

  const genre = await genresRepository.getById(movieData.genre_id);
  if (!genre) {
    throw new HTTPError(404, "Genre not found");
  }
}

export async function create(body) {
  // 1. Zod tjekker typer og format
  const newMovieData = MovieDto.parse(body);

  // 2. Servicen tjekker forretningsreglerne
  await validateMovie(newMovieData);

  // 3. Repository gemmer i databasen
  const newMovie = await moviesRepository.create(newMovieData);
  return new MovieModel(newMovie);
}

export async function update(id, body) {
  const newMovieData = MovieDto.parse(body);

  await validateMovie(newMovieData);

  const movie = await moviesRepository.update(id, newMovieData);

  if (!movie) throw new HTTPError(404, "Movie does not exist");
  return new MovieModel(movie);
}
