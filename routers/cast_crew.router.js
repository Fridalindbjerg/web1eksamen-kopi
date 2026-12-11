import express from "express";
import * as cast_crewController from "../controllers/cast_crew.controller.js";

const cast_crewRouter = express.Router();

cast_crewRouter.put(
  "/:movie_id/persons/:person_id/roles/:role_id",
  cast_crewController.addCast_crew,
);
cast_crewRouter.delete(
  "/:movie_id/persons/:person_id/roles/:role_id",
  cast_crewController.removeCast_crew,
);

export default cast_crewRouter;
