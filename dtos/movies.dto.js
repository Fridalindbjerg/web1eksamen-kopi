import * as z from "zod";

// Default billede til movies
// const DEFAULT_MOVIE_IMAGE = "http://localhost:3000/images/movies/default-movie.jpg";
const DEFAULT_MOVIE_IMAGE = "https://picsum.photos/seed/default-movie/400/600";

export const MovieDto = z.object({
  title: z.string().min(1),
  genre_id: z.number().int(),
  runtime: z.number().int().positive(),
  release_date: z.iso.date(),
  image: z.url().default(DEFAULT_MOVIE_IMAGE),
  description: z.string().optional(),
});
