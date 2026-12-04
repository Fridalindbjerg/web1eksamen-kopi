import * as genresRepository from "../repositories/genres.repository.js";
import { GenreDto } from "../dtos/genres.dto.js";

import HTTPError from "../errorhandling/HTTPError.js";

// Get all genres
export async function getAll(req, res) {
    const allGenres = await genresRepository.getAll();
    console.log("all Genres:", allGenres);
    res.json(allGenres);
}

// Get a single genre
export async function getById(req, res) {
  const id = req.params.id;
  const genre = await genresRepository.getById(id);

  if (genre) {
    return res.status(200).json(genre);
  }

  throw new HTTPError(404, "Genre not found")
}


// Create new genre
export async function create(req, res) {
  const genre = req.body;
  const newGenreData = GenreDto.parse(genre);
  const newGenre = await genresRepository.create(newGenreData);
  if(newGenre) {
  return res.status(201).json(newGenre);
  }
    throw new HTTPError(404, "Genre not found");
} 

// Update existing genre
export async function update(req, res) {
  const id = req.params.id;
  const newGenreData = GenreDto.parse(req.body);
  const genre = await genresRepository.update(id, newGenreData);


  if (!genre) throw new HTTPError(404, "Genre does not exist");

  return res.status(200).json(genre);
}

// Delete existing genre

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await genresRepository.remove(id);

  if (deleted) return res.sendStatus(204);

  throw new HTTPError(404, "genre does not exist");
}