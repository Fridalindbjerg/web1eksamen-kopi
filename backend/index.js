import express from "express";
import cors from "cors";
import errorhandler from "./errorhandling/errorhandler.js";
import moviesRouter from "./routers/movies.router.js";
import rolesRouter from "./routers/roles.router.js";
import genresRouter from "./routers/genres.router.js";
import personsRouter from "./routers/persons.router.js";
import cast_crewRouter from "./routers/cast_crew.router.js";

const app = express();

const port = 3000;

app.use(express.json());

// Til defaultbilleder
app.use(express.static("public"));

app.use(cors());

app.get("/", (req, res) => res.send("Hello World"));

app.use("/movies", moviesRouter);
app.use("/persons", personsRouter);
app.use("/genres", genresRouter);
app.use("/roles", rolesRouter);
app.use("/movies", cast_crewRouter);

app.use(errorhandler);

app.listen(port, () => console.log(`Server running on http://localhost:${port}`));
