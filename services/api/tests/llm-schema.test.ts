import { describe, expect, it } from "vitest";
import {
	IncidentTriageJsonSchema,
	parseIncidentTriage,
} from "../src/llm/schema.ts";

describe("IncidentTriageSchema", () => {
	it("accepts a valid LLM JSON payload", () => {
		const raw = JSON.stringify({
			severity: "sev2",
			summary:
				"Elevated p99 latency on pgvector HNSW queries after bulk ingest.",
			confidence: 0.88,
			suspectedComponents: ["postgres", "embedding-worker"],
			recommendedActions: [
				"Check HNSW index memory usage",
				"Throttle ingest concurrency",
			],
		});

		const parsed = parseIncidentTriage(raw);
		expect(parsed.severity).toBe("sev2");
		expect(parsed.suspectedComponents).toHaveLength(2);
	});

	it("rejects hallucinated extra properties (strictObject)", () => {
		const raw = JSON.stringify({
			severity: "sev3",
			summary: "Minor increase in 429 rate limits from upstream LLM provider.",
			confidence: 0.75,
			suspectedComponents: ["llm-client"],
			recommendedActions: ["Enable exponential backoff"],
			hallucinatedField: true,
		});

		expect(() => parseIncidentTriage(raw)).toThrow(/violated schema/);
	});

	it("exports a valid JSON Schema for structured outputs", () => {
		expect(IncidentTriageJsonSchema).toMatchObject({
			type: "object",
			additionalProperties: false,
		});
	});
});
