import * as rolesRepository from "../repositories/roles.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
import { RoleDto } from "../dtos/roles.dto.js";

// Get all roles
export async function getAll(req, res) {
    const allRoles = await rolesRepository.getAll();
    console.log("all Roles:", allRoles);
    res.json(allRoles);
}

// Get a single role
export async function getById(req, res) {
  const id = req.params.id;
  const role = await rolesRepository.getById(id);

  if (role) {
    return res.status(200).json(role);
  }

  throw new HTTPError(404, "Role not found")
}

// Create new role
export async function create(req, res) {
  const role = req.body;
  const newRoleData = RoleDto.parse(role);
  // RETTES EVT MED ZOD!!!
  if (!req.body.name) throw new HTTPError(400, "Name is required");
  
  const newRole = await rolesRepository.create(newRoleData);
  if(newRole) {
  return res.status(201).json(newRole);
  }
} 

// Update existing role
// Update existing role
export async function update(req, res) {
  const id = req.params.id;
  const newRoleData = RoleDto.parse(req.body);
  const role = await rolesRepository.update(id, newRoleData);

  if (!role) throw new HTTPError(404, "Role does not exist");

  return res.status(200).json(role);
}
// Delete existing role

//OBS denne (DELETE) hedder remove og ikke delete, da delete er et
//reserveret ord i JS.
export async function remove(req, res) {
  const id = req.params.id;
  const deleted = await rolesRepository.remove(id);

  if (deleted) return res.sendStatus(204);

  throw new HTTPError(404, "Role does not exist");
}