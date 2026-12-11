import { pool } from "../db.js";

//her laver vi en funktion der tjekker om en rolle er i brug i cast_crew tabellen. Det gør vi så vi kan forhindre at en rolle bliver slettet hvis den er i brug.
export async function isRoleUsedInCastCrew(roleId) {
  const result = await pool.query("SELECT 1 FROM cast_crew WHERE role_id = $1 LIMIT 1", [roleId]);
  return result.rowCount > 0;
}

export async function isPersonUsedInCastCrew(personId) {
  const result = await pool.query("SELECT 1 FROM cast_crew WHERE person_id = $1 LIMIT 1", [personId]);
  return result.rowCount > 0;
}
