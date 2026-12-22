import * as genresRepository from "../repositories/genres.repository.js";
import * as moviesRepository from "../repositories/movies.repository.js";
import { GenreDto } from "../dtos/genres.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";

// Get single genre by id
export async function getById(id) {
  const genre = await genresRepository.getById(id);
  if (!genre) throw new HTTPError(404, "Genre not found");

  return genre;
}

// Create new genre
export async function create(body) {
  // Zod tjekker typer og format
  const newGenreData = GenreDto.parse(body);

  const doesExist = await genresRepository.getByName(newGenreData.name);

  if (doesExist) throw new HTTPError(409, "Genre already exists");

  const newGenre = await genresRepository.create(newGenreData);

  return newGenre;
}

// Update existing genre
export async function update(id, body) {
  const newGenreData = GenreDto.parse(body);

  const doesExist = await genresRepository.getByName(newGenreData.name);

  if (doesExist && doesExist.id !== Number(id)) {
    throw new HTTPError(409, "Genre already exists");
  }

  const genre = await genresRepository.update(id, newGenreData);

  if (!genre) throw new HTTPError(404, "Genre does not exist");
  return genre;
}

// Delete existing genre

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(id) {
  // 1. Findes genren?
  const genre = await genresRepository.getById(id);
  if (!genre) throw new HTTPError(404, "Genre does not exist");

  // 2. Bruges den i en film? Så må den ikke slettes
  const isUsed = await moviesRepository.isGenreUsedInMovies(id);
  if (isUsed)
    throw new HTTPError(
      409,
      "This genre can't be deleted because it's used in one or more movies",
    );

  // 3. Slet den
  return genresRepository.remove(id);
}
