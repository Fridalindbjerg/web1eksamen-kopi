import * as cast_crewRepository from "../repositories/cast_crew.repository.js";
import * as rolesRepository from "../repositories/roles.repository.js";
import * as personsRepository from "../repositories/persons.repository.js";
import * as moviesRepository from "../repositories/movies.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
import { cast_crewDto } from "../dtos/cast_crew.dto.js";

export async function addCast_crew(movie_id, person_id, role_id) {
  const body = { movie_id, person_id, role_id };

  const newCast_crew = cast_crewDto.parse(body);

  await validateCast_crew(
    newCast_crew.movie_id,
    newCast_crew.person_id,
    newCast_crew.role_id,
  );

  const doesExist = await cast_crewRepository.getCast_crew(
    newCast_crew.movie_id,
    newCast_crew.person_id,
    newCast_crew.role_id,
  );

  if (doesExist) throw new HTTPError(409, "Combination already exists");

  const result = await cast_crewRepository.addCast_crew(
    newCast_crew.movie_id,
    newCast_crew.person_id,
    newCast_crew.role_id,
  );

  return result;
}
export async function removeCast_crew(movie_id, person_id, role_id) {
  const body = { movie_id, person_id, role_id };

  const newCast_crew = cast_crewDto.parse(body);

  await validateCast_crew(
    newCast_crew.movie_id,
    newCast_crew.person_id,
    newCast_crew.role_id,
  );

  const result = await cast_crewRepository.removeCast_crew(
    newCast_crew.movie_id,
    newCast_crew.person_id,
    newCast_crew.role_id,
  );

  if (!result)
    throw new HTTPError(404, "The combination of id's does not exist");
  return result;
}

async function validateCast_crew(movie_id, person_id, role_id) {
  const movie = await moviesRepository.getById(movie_id);
  if (!movie) {
    throw new HTTPError(404, "Movie not found");
  }
  const person = await personsRepository.getById(person_id);
  if (!person) {
    throw new HTTPError(404, "Person not found");
  }
  const role = await rolesRepository.getById(role_id);
  if (!role) {
    throw new HTTPError(404, "Role not found");
  }
}
