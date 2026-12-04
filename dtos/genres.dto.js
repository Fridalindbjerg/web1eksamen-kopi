import * as z from "zod";

export const GenreDto = z.object({
  name: z.string().min(1).max(100),
});  
