import * as z from "zod";

export const MovieDto = z.object({
  title: z.string().min(1),
  genre_id: z.number().int(),
  runtime: z.number().int().positive(),
  release_date: z.iso.date(),
});
