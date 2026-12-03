import express from "express";

const app = express();
const port = 3000;

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.get("/", (req, res) => {
  res.json({ message: "Backend virker!" });
});

app.listen(port, () => console.log(`Server kører på http://localhost:${port}`));
