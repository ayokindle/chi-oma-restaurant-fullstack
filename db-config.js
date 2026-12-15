// PostgreSQL configuration for the setup and cleanup scripts.
// The values come from .env (see .env.example), the same ones server.cjs uses.
import 'dotenv/config';

export default {
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME, // The DB the app uses (setup creates it, so it must not exist yet)
  adminDatabase: process.env.DB_ADMIN_NAME || 'postgres', // An existing DB, used when creating/dropping the app DB
  password: process.env.DB_PASSWORD,
  port: Number(process.env.DB_PORT) || 5432,
};
