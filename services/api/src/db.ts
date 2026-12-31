import { Pool } from "pg";
import { pino } from "pino";

const logger = pino({ name: "db" });

export function createDbPool(databaseUrl: string): Pool {
	const pool = new Pool({
		connectionString: databaseUrl,
		max: 10,
		idleTimeoutMillis: 30_000,
		connectionTimeoutMillis: 5_000,
	});
	pool.on("error", (err) => {
		logger.error({ err }, "idle PostgreSQL client error");
	});
	return pool;
}

export async function checkDbReady(
	pool: Pool,
): Promise<{ ok: boolean; pgvectorVersion: string | null }> {
	const { rows } = await pool.query<{ extversion: string }>(
		"SELECT extversion FROM pg_extension WHERE extname = 'vector'",
	);
	const pgvectorVersion = rows[0]?.extversion ?? null;
	return { ok: pgvectorVersion !== null, pgvectorVersion };
}
