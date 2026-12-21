import * as rolesService from "../services/roles.service.js";

export async function getAll(req, res) {
  const roles = await rolesService.getAll();
  return res.status(200).json(roles);
}

export async function getById(req, res) {
  const role = await rolesService.getById(req.params.id);
  return res.status(200).json(role);
}

export async function create(req, res) {
  const newRole = await rolesService.create(req.body);
  return res.status(201).json(newRole);
}

export async function update(req, res) {
  const role = await rolesService.update(req.params.id, req.body);
  return res.status(200).json(role);
}

export async function remove(req, res) {
  await rolesService.remove(req.params.id);
  return res.sendStatus(204);
}
