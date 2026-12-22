import * as genresRepository from "../repositories/genres.repository.js";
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
  const deleted = await genresRepository.remove(id);

  if (!deleted) throw new HTTPError(404, `Nothing was deleted. No genre was found with id ${id}`, "Check if id is correct");
  return deleted;
}
