import "dotenv/config";
import { Pool, types } from "pg";

// Gør så datoer (fx udgivelsesdato på film) vises som "2024-05-12"
// i stedet for et fuldt tidsstempel:
types.setTypeParser(1082, (value) => value);

export const pool = new Pool({
  host: process.env.PGHOST,
  port: process.env.PGPORT,
  database: process.env.PGDATABASE,
  user: process.env.PGUSER,
  password: process.env.PGPASSWORD,
});