import { join } from "node:path";
import { migrate as drizzleMigrate } from "drizzle-orm/node-postgres/migrator";
import type { Db } from "./db";

/**
 * The migrations, which drizzle-kit writes from schema.ts
 * (`npm run db:generate -- <name>`). From the working directory, not from
 * this module: in the production build this code lives in a bundle, and the
 * Dockerfile copies the folder to the same path under /app.
 */
export const MIGRATIONS_DIR = join(process.cwd(), "src", "db", "migrations");

/** Applies every migration not applied yet, in order. */
export async function migrate(db: Db) {
  await drizzleMigrate(db, { migrationsFolder: MIGRATIONS_DIR });
}
