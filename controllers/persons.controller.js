import * as personsService from "../services/persons.service.js";

// Get all (eller kun dem med en bestemt rolle, fx ?role=director)
// ?limit begrænser antallet, fx /persons?role=actor&limit=8
export async function getAll(req, res) {
  const allPersons = await personsService.getAll(req.query.role, req.query.limit);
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
