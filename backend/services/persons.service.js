import * as personsRepository from "../repositories/persons.repository.js";
import * as castCrewRepository from "../repositories/cast_crew.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
import { PersonDto } from "../dtos/persons.dto.js";
import PersonModel from "../models/persons.model.js";

//ny GET ALL funktion. til når vi skal filtrere personer baseret på deres rolle. fx hvis vi vil have alle skuespillere eller alle instruktører. Vi sender rollen med som parameter, og hvis der er en rolle, så kaldes getByRole i personsRepository, ellers kaldes getAll.
export async function getAll(role, limit) {
  let limitNumber;

  // Kun hvis der står ?limit i URL'en, skal den tjekkes. Ellers forbliver limitNumber undefined, og der hentes alle.
  if (limit !== undefined) {
    // her laver vi limit om til et tal i stedet for en string
    limitNumber = Number(limit);

    // Tjekker at limit er et helt tal (afviser fx "abc" og "2.5")
    if (!Number.isInteger(limitNumber)) {
      throw new HTTPError(400, "Limit must be a whole number");
    }

    // Limit skal være mindst 1. 0 ville give en tom liste, og negative tal (fx -4) giver fejl i databasen.
    if (limitNumber < 1) {
      throw new HTTPError(400, "Limit must be at least 1");
    }
  }

  if (role === "crew") {
    return personsRepository.getCrew(limitNumber);
  }
  if (role) {
    return personsRepository.getByRole(role, limitNumber);
  }
  return personsRepository.getAll(limitNumber);
}

export async function getById(id) {
  const person = await personsRepository.getById(id);

  if (!person) throw new HTTPError(404, "Person does not exist");

  return new PersonModel(person);
}

//------

//Hjælpefunktion til at validere persondata og tjekke om datoerne for fødselsdag og dødsdag er gyldige.
function validatePerson(personData) {
  const { birth_date, death_date } = personData;

  //if: den indtastede fødselsdato er senere end dags dato, så kastes en HTTPError med status 400 og en besked om, at fødselsdatoen ikke må være i fremtiden.
  if (new Date(birth_date) > new Date()) {
    throw new HTTPError(400, "Birth date cannot be in the future");
  }

  //if: den indtastede dødsdag er senere end dags dato, så kastes en HTTPError med status 400 og en besked om, at døgsdag ikke må være i fremtiden (vi kan jo ikke vide hvornår folk dør :-).
  if (new Date(death_date) > new Date()) {
    throw new HTTPError(400, "Death date cannot be in the future");
  }

  //if dødsdatoen er "mindre" end fødselsdagen så kastes en HHTP error med status 400 og en besked om, at dødsdatoen skal være efter fødselsdagen.
  //der står basically: death_date OG birth_date OG xyz. Altså, findes der en dødsdato OG findes der en fødselsdato OG er dødsdatoen mindre end eller lig med fødselsdatoen, så kastes en HTTPError med status 400 og en besked om, at dødsdatoen skal være efter fødselsdatoen.
  if (death_date && birth_date && new Date(death_date) <= new Date(birth_date)) {
    throw new HTTPError(400, "Death date must be after birth date");
  }
}

// SearchQuery for persons filtreret for roles ("actor", "director" el. "crew")
export async function search(searchQuery, role) {
  // trim() fjerner mellemrum før og efter ord
  searchQuery = searchQuery.trim();

  if (searchQuery === "") {
    throw new HTTPError(400, "Search cannot be empty");
  }

  if (role === "crew") {
    return personsRepository.searchCrew(searchQuery);
  }

  return personsRepository.searchByRole(searchQuery, role);
}

export async function create(body) {
  const personData = PersonDto.parse(body);
  validatePerson(personData);
  const newPerson = await personsRepository.create(personData);
  return new PersonModel(newPerson);
}

export async function update(id, body) {
  const personData = PersonDto.parse(body);
  validatePerson(personData);
  const person = await personsRepository.update(id, personData);

  if (!person) throw new HTTPError(404, "Person does not exist");

  return new PersonModel(person);
}

export async function remove(id) {
  const person = await personsRepository.getById(id);
  if (!person) throw new HTTPError(404, "Person does not exist");

  if (await castCrewRepository.isPersonUsedInCastCrew(id)) {
    throw new HTTPError(409, "Person is used in a movie and cannot be deleted");
  }

  return personsRepository.remove(id);
}
