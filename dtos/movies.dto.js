import * as z from "zod";

// Default billede til movies
const DEFAULT_MOVIE_IMAGE = "http://localhost:3000/images/movies/default-movie.jpg";

export const MovieDto = z.object({
  title: z.string().min(1),
  genre_id: z.number().int(),
  runtime: z.number().int().positive(),
  release_date: z.iso.date(),
  image: z
    .url()
    .nullish()
    .transform((url) => url ?? DEFAULT_PERSON_IMAGE),
  description: z.string().nullish(),
});
