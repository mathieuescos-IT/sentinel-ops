import { describe, expect, it } from "vitest";
import { createDbPool } from "../src/db.ts";

describe("createDbPool", () => {
	it("survives an error emitted by an idle client", async () => {
		const pool = createDbPool("postgresql://user:password@127.0.0.1:1/db");

		expect(() =>
			pool.emit("error", new Error("connection terminated")),
		).not.toThrow();

		await pool.end();
	});
});
