import * as moviesRepository from "../repositories/movies.repository.js";
import * as moviesService from "../services/movies.service.js";
import { MovieDto } from "../dtos/movies.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";

// Get all movies
export async function getAll(req, res) {
  const allMovies = await moviesRepository.getAll();
  console.log("all Movies:", allMovies);
  res.json(allMovies);
}

// Get a single movie
export async function getById(req, res) {
  const id = req.params.id;
  const movie = await moviesService.getById(id);
  return res.status(200).json(movie);
}

// Create new movies
export async function create(req, res) {
  const body = req.body;
  const newMovie = await moviesService.create(body);
  res.status(201).json(newMovie);
}

// Update existing movie
export async function update(req, res) {
  const id = req.params.id;
  const body = req.body;
  const movie = await moviesService.update(id, body);
  return res.status(200).json(movie);
}

// Delete existing movie

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await moviesRepository.remove(id);

  if (deleted) return res.sendStatus(204);

  // måske ikke 404, men en er slettet - 404 er jo negativ
  throw new HTTPError(404, "Movie does not exist");
}
