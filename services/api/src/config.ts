import * as z from "zod";

const EnvSchema = z.object({
	DATABASE_URL: z
		.string()
		.min(1)
		.refine(
			(value) =>
				value.startsWith("postgres://") || value.startsWith("postgresql://"),
			"DATABASE_URL must be a PostgreSQL connection string",
		),
	PORT: z.coerce.number().int().min(1).max(65535).default(3000),
	LOG_LEVEL: z.enum(["debug", "info", "warn", "error"]).default("info"),
});

export type AppConfig = z.infer<typeof EnvSchema>;

export function loadConfig(env: NodeJS.ProcessEnv = process.env): AppConfig {
	const result = EnvSchema.safeParse(env);
	if (!result.success) {
		throw new Error(
			`Invalid environment configuration:\n${z.prettifyError(result.error)}`,
		);
	}
	return result.data;
}
