import express from "express";
import * as genresController from "../controllers/genres.controller.js";

const genresRouter = express.Router();

genresRouter.get("/", genresController.getAll);
genresRouter.get("/:id", genresController.getById);
genresRouter.post("/", genresController.create);
genresRouter.put("/:id", genresController.update);
genresRouter.delete("/:id", genresController.remove);

export default genresRouter;
