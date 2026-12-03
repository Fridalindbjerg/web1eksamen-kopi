import express from "express";
import * as moviesController from "../controllers/movies.controller.js";

const moviesRouter = express.Router();

moviesRouter.get("/", moviesController.getAll);
moviesRouter.get("/:id", moviesController.getById);
moviesRouter.post("/", moviesController.create);
moviesRouter.put("/:id", moviesController.update);
moviesRouter.delete("/:id", moviesController.remove);

export default moviesRouter;
