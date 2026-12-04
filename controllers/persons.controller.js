import * as personsRepository from "../repositories/persons.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
import { PersonDto } from "../dtos/persons.dto.js";

// Get all persons
export async function getAll(req, res) {
    const allPersons = await personsRepository.getAll();
    console.log("all persons:", allPersons);
    res.json(allPersons);
}

// Get a single person
export async function getById(req, res) {
  const id = req.params.id;
  const person = await personsRepository.getById(id);

  if (person) {
    return res.status(200).json(person);
  }

  throw new HTTPError(404, "Person not found")
}

// Create new person
export async function create(req, res) {
  const person = req.body;
  const newPersonData = PersonDto.parse(person);
  const newPerson = await personsRepository.create(newPersonData);
  
  if(newPerson) {
  return res.status(201).json(newPerson);
  }
    throw new HTTPError(404, "Person not found");
} 

// Update existing person
export async function update(req, res) {
  const id = req.params.id;
  const newPersonData = PersonDto.parse(req.body);
  const person = await personsRepository.update(id, newPersonData);

  
  if (!person) throw new HTTPError(404, "Person does not exist");

  return res.status(200).json(person);
}

