import * as personsService from "../services/persons.service.js";

// Get all (eller kun dem med en bestemt rolle, fx ?role=director)
// ?limit begrænser antallet, fx /persons?role=actor&limit=8
export async function getAll(req, res) {
  const search = req.query.search; // <- Læser ?search fra URL'en
  const role = req.query.role; // <- for sin egen variabel da den bruges to steder (så læses kun 1 gang fra req.query).

  // tjekker først, om clienten har skrevet i søgefeltet - hvis ja, hent det der søges efter
  if (search) {
    const persons = await personsService.search(search, role);
    return res.status(200).json(persons);
  }
  // hvis ikke client har søgt - hent limited persons
  // Læser ?limit fra URL'en (fx /persons?limit=6) - sendes videre til servicen.
  // Står ingen ?limit, el. er req.query.limit undefined - henter servicen alle personer.
  const allPersons = await personsService.getAll(role, req.query.limit);
  res.status(200).json(allPersons);
}

// Get single
export async function getById(req, res) {
  const person = await personsService.getById(req.params.id);
  res.status(200).json(person);
}

// Create new person
export async function create(req, res) {
  const newPerson = await personsService.create(req.body);
  res.status(201).json(newPerson);
}

// Update person
export async function update(req, res) {
  const person = await personsService.update(req.params.id, req.body);
  res.status(200).json(person);
}

// Delete existing person
export async function remove(req, res) {
  const deleted = await personsService.remove(req.params.id);
  res.status(200).json(deleted);
}
