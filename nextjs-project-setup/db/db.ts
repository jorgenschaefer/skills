import { drizzle, type NodePgDatabase } from "drizzle-orm/node-postgres";
import { Pool } from "pg";

/**
 * Columns are snake_case in the database, keys camelCase in TypeScript.
 * drizzle.config.ts uses the same setting, so drizzle-kit writes the names
 * the queries use.
 */
export const CASING = "snake_case";

/** The database, outside a transaction. */
export type Db = NodePgDatabase;

/**
 * A transaction. A function that must run inside one takes this type, not
 * `Db`: given the database, Drizzle would quietly open a transaction of its
 * own, and a savepoint or a lock would no longer do what the caller meant.
 */
export type Transaction = Parameters<Parameters<Db["transaction"]>[0]>[0];

/**
 * One pool per process. Next.js may load this module more than once, so the
 * database hangs on globalThis. It is made on first use, so `next build`
 * works without a DATABASE_URL.
 */
const globalForDb = globalThis as unknown as { db?: Db };

export function getDb(): Db {
  if (!globalForDb.db) {
    const connectionString = process.env.DATABASE_URL;
    if (!connectionString) throw new Error("DATABASE_URL is not set.");
    globalForDb.db = drizzle({
      client: new Pool({ connectionString }),
      casing: CASING,
    });
  }
  return globalForDb.db;
}
