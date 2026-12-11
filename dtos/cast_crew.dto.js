import * as z from "zod";

export const cast_crewDto = z.object({
  movie_id: z.coerce.number().int().positive(),
  person_id: z.coerce.number().int().positive(),
  role_id: z.coerce.number().int().positive(),
});
