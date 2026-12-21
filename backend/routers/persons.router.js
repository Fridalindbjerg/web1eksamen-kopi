import express from "express";
import * as personsController from "../controllers/persons.controller.js";

const personsRouter = express.Router();

personsRouter.get("/", personsController.getAll);
personsRouter.get("/:id", personsController.getById);
personsRouter.post("/", personsController.create);
personsRouter.put("/:id", personsController.update);
personsRouter.delete("/:id", personsController.remove);

export default personsRouter;