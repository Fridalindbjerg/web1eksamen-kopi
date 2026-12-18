import * as z from "zod";

// Default billede til personer
const DEFAULT_PERSON_IMAGE = "http://localhost:3000/images/persons/default-person.jpg";

export const PersonDto = z.object({
  name: z.string().min(1).max(100),
  birth_date: z.iso.date().nullish(),
  death_date: z.iso.date().nullish(),
  description: z.string().nullish(),
  gender: z.string().nullish(),
  nationality: z.string().nullish(),
  image: z
    .url()
    .nullish()
    .transform((url) => url ?? DEFAULT_PERSON_IMAGE),
});
