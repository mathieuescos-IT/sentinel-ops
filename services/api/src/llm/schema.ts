import * as z from "zod";

export const IncidentTriageSchema = z.strictObject({
	severity: z.enum(["sev1", "sev2", "sev3", "sev4"]),
	summary: z.string().min(10).max(500),
	confidence: z.number().min(0).max(1),
	suspectedComponents: z.array(z.string().min(1)).min(1).max(10),
	recommendedActions: z.array(z.string().min(1)).min(1).max(10),
});

export type IncidentTriage = z.infer<typeof IncidentTriageSchema>;

export const IncidentTriageJsonSchema = z.toJSONSchema(IncidentTriageSchema);

export function parseIncidentTriage(rawJson: string): IncidentTriage {
	let parsed: unknown;
	try {
		parsed = JSON.parse(rawJson);
	} catch (error) {
		throw new Error(`LLM returned invalid JSON: ${String(error)}`);
	}

	const result = IncidentTriageSchema.safeParse(parsed);
	if (!result.success) {
		throw new Error(
			`LLM output violated schema:\n${z.prettifyError(result.error)}`,
		);
	}
	return result.data;
}
