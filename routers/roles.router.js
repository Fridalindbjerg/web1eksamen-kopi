import express from "express";
import * as rolesController from "../controllers/roles.controller.js";

const rolesRouter = express.Router();

rolesRouter.get("/", rolesController.getAll);
rolesRouter.get("/:id", rolesController.getById);
rolesRouter.post("/", rolesController.create);
rolesRouter.put("/:id", rolesController.update);
rolesRouter.delete("/:id", rolesController.remove);

export default rolesRouter;
