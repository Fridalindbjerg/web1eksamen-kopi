import * as z from "zod"

export const RoleDto = z.object({
    name: z.string().min(1).max(50)
})