import * as z from "zod"

export const PersonDto = z.object({
    name: z.string().min(1).max(100),
    birth_date: z.iso.date().nullish(),
    death_date: z.iso.date().nullish(),
    description: z.string().nullish(),
    gender: z.string().nullish(),
    nationality: z.string().nullish()
})