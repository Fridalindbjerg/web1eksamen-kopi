import * as genresRepository from "../repositories/genres.repository.js";
import * as genresService from "../services/genres.service.js";
import { GenreDto } from "../dtos/genres.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";

// Get all genres
export async function getAll(req, res) {
  const allGenres = await genresRepository.getAll();
  console.log("all Genres:", allGenres);
  res.json(allGenres);
}

// Get single genre by id
export async function getById(req, res) {
  const id = req.params.id;
  const genre = await genresService.getById(id);
  return res.status(200).json(genre);
}

// Create new genre
export async function create(req, res) {
  const body = req.body;
  const newGenre = await genresService.create(body);
  res.status(201).json(newGenre);
}

// Update existing genre
export async function update(req, res) {
  const id = req.params.id;
  const body = req.body;

  const genre = await genresService.update(id, body);

  res.status(200).json(genre);
}

// Delete existing genre

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await genresService.remove(id);

  res.sendStatus(204);
}
