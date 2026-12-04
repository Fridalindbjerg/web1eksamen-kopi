import * as z from "zod";

export const MovieDto = z.object({
  title: z.string(),
  genre_id: z.number().int(),
    runtime: z.number().int(),
release_date: z.iso.date(),
});  
