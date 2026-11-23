import { existsSync, readFileSync } from "node:fs";
import { join } from "node:path";
import {
  type DrizzleSnapshotJSON,
  generateDrizzleJson,
  generateMigration,
} from "drizzle-kit/api";
import { describe, expect, it } from "vitest";
import { CASING } from "./db";
import { MIGRATIONS_DIR } from "./migrations";
import * as schema from "./schema";

/** What the migrations make of the database: drizzle-kit's last snapshot. */
function lastSnapshot(): DrizzleSnapshotJSON {
  const journalFile = join(MIGRATIONS_DIR, "meta", "_journal.json");
  // No migrations yet: an empty database.
  if (!existsSync(journalFile)) {
    return generateDrizzleJson({}, undefined, undefined, CASING);
  }
  const journal = JSON.parse(readFileSync(journalFile, "utf8")) as {
    entries: { idx: number }[];
  };
  const last = journal.entries.at(-1)?.idx ?? 0;
  const file = `${String(last).padStart(4, "0")}_snapshot.json`;
  return JSON.parse(readFileSync(join(MIGRATIONS_DIR, "meta", file), "utf8"));
}

describe("the migrations", () => {
  it("make the database that schema.ts describes (run `npm run db:generate -- <name>`)", async () => {
    const current = generateDrizzleJson(schema, undefined, undefined, CASING);
    expect(await generateMigration(lastSnapshot(), current)).toEqual([]);
  });
});
