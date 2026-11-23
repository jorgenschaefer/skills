/** Runs once when the server starts: applies the migrations not applied yet. */
export async function register() {
  if (process.env.NEXT_RUNTIME === "nodejs") {
    const { getDb } = await import("./db/db");
    const { migrate } = await import("./db/migrations");
    await migrate(getDb());
  }
}
