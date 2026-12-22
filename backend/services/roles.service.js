import * as rolesRepository from "../repositories/roles.repository.js";
import * as castCrewRepository from "../repositories/cast_crew.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
import { RoleDto } from "../dtos/roles.dto.js";

export async function getAll() {
  return rolesRepository.getAll();
}

export async function getById(id) {
  const role = await rolesRepository.getById(id);
  if (!role) throw new HTTPError(404, "Role does not exist");
  return role;
}

export async function create(body) {
  const newRoleData = RoleDto.parse(body);

  //tjekker om rollenavnet allerede bliver brugt i databasen, hvis det gør, så kaster vi en HTTPError med status 409 (Conflict) og en besked om at rollen allerede eksisterer.
  if (await rolesRepository.getByName(newRoleData.name)) {
    throw new HTTPError(409, "Role already exists");
  }
  return rolesRepository.create(newRoleData);
}

export async function update(id, body) {
  const newRoleData = RoleDto.parse(body);

  const doesExist = await rolesRepository.getByName(newRoleData.name);

  if (doesExist && doesExist.id !== Number(id)) {
    throw new HTTPError(409, "Role already exists");
  }
  const role = await rolesRepository.update(id, newRoleData);
  if (!role) throw new HTTPError(404, "Role does not exist");
  return role;
}

export async function remove(id) {
  const role = await rolesRepository.getById(id);
  if (!role) throw new HTTPError(404, "Role does not exist");

  const isUsed = await castCrewRepository.isRoleUsedInCastCrew(id);
  if (isUsed)
    throw new HTTPError(
      409,
      "This role can't be deleted because it's used in one or more movies",
    );

  return rolesRepository.remove(id);
}
