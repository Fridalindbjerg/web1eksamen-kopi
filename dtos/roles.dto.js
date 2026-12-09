import * as z from "zod"

export const RoleDto = z.object({
    name: z.string().trim().min(1).max(50).transform((s) => s.toLowerCase().replace(/\b\w/g, (c) => c.toUpperCase()))
})