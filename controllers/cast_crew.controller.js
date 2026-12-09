import * as cast_crewRepository from "../repositories/cast_crew.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";

export async function addCast_crew(req, res) {
  const { movie_id, person_id, role_id } = req.params;
  const result = await cast_crewRepository.addCast_crew(
    movie_id,
    person_id,
    role_id,
  );

  if (result) {
    return res.status(200).json(result);
  }
  throw new HTTPError(404, "The combination of id's does not exist");
}

export async function removeCast_crew(req, res) {
  const { movie_id, person_id, role_id } = req.params;

  const result = await cast_crewRepository.removeCast_crew(
    movie_id,
    person_id,
    role_id,
  );
  if (result) {
    return res.status(200).json(result);
  }
  throw new HTTPError(404, "The combination of id's does not exist");
}
