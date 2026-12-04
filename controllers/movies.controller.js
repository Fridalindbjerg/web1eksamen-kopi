import * as moviesRepository from "../repositories/movies.repository.js";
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
  const movie = await moviesRepository.getById(id);

  if (movie) {
    return res.status(200).json(movie);
  }

  throw new HTTPError(404, "Movie not found")
}

// Create new movies
export async function create(req, res) {
  const movie = req.body;
  const newMovieData = MovieDto.parse(movie);
  const newMovie = await moviesRepository.create(newMovieData);
  res.status(201).json(newMovie);
}
  
    throw new HTTPError(404, "Movie not found");
} 

// Update existing movie
export async function update(req, res) {
  const id = req.params.id;
  const newMovieData = MovieDto.parse(req.body);
  const movie = await moviesRepository.update(id, newMovieData);

  const oldMovie = await moviesRepository.getById(id);
  if (!oldMovie) throw new HTTPError(404, "Movie does not exist");

  return res.status(200).json(movie);
}

// Delete existing movie

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await moviesRepository.remove(id);

  if (deleted) return res.sendStatus(204);

  throw new HTTPError(404, "Movie does not exist");
}
