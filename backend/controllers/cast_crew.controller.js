import * as cast_crewService from "../services/cast_crew.service.js";

export async function addCast_crew(req, res) {
  const { movie_id, person_id, role_id } = req.params;
  const result = await cast_crewService.addCast_crew(
    movie_id,
    person_id,
    role_id,
  );

  res.status(200).json(result);
}

export async function removeCast_crew(req, res) {
  const { movie_id, person_id, role_id } = req.params;

  const result = await cast_crewService.removeCast_crew(
    movie_id,
    person_id,
    role_id,
  );
  res.status(200).json(result);
}
