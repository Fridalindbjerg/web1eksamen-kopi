import * as moviesService from "../services/movies.service.js";

// Get all (med search query)
export async function getAll(req, res) {
  const search = req.query.search; // <- Læser ?search fra URL'en

  // vi tjekker først, om clienten har skrevet noget i søgefeltet - hvis ja, hent det der søges efter
  if (search) {
    const movies = await moviesService.search(search);
    return res.status(200).json(movies);
  }

  // hvis ikke client har søgt, så hent limited film
  // Læser ?limit fra URL'en (fx /movies?limit=6) og sender den videre til servicen.
  // Står der ingen ?limit, er req.query.limit undefined, og servicen henter alle film.
  const limit = req.query.limit;
  const allMovies = await moviesService.getAll(limit);
  res.status(200).json(allMovies);
}

// Get single
export async function getById(req, res) {
  const id = req.params.id;
  const movie = await moviesService.getById(id);
  return res.status(200).json(movie);
}

// Create new movie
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
  res.status(200).json(movie);
}

// Delete existing movie
//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await moviesService.remove(id);

  res.sendStatus(204);
}
