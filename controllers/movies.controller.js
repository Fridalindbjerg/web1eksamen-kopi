import * as moviesRepository from "../repositories/movies.repository.js";
import { MovieDto } from "../dtos/movies.dto.js";
export async function getAll(req, res) {
  const allMovies = await moviesRepository.getAll();
  console.log("all Movies:", allMovies);
  res.json(allMovies);
}

export async function getById(req, res) {
  const id = req.params.id;
  const movie = await moviesRepository.getById(id);

  if (movie) {
    res.status(200).json(movie);
  } else {
    res.sendStatus(404);
  }
}

export async function create(req, res) {
  const movie = req.body;
  const newMovieData = MovieDto.parse(movie);
  const newMovie = await moviesRepository.create(newMovieData);
  res.status(201).json(newMovie);
}

export async function update(req, res) {
  const id = req.params.id;
  const newMovieData = MovieDto.parse(req.body);
  const movie = await moviesRepository.update(id, newMovieData);

  if (movie) {
    res.status(200).json(movie);
  } else {
    res.sendStatus(404);
  }
}

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await moviesRepository.remove(id);

  if (deleted) {
    res.sendStatus(204);
  } else {
    res.sendStatus(404);
  }
}
