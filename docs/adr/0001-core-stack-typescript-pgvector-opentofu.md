# ADR-0001: Core Stack — TypeScript Strict, PostgreSQL + pgvector, and OpenTofu

- **Status:** Accepted
- **Date:** 2026-12-31

## Context

SentinelOps requires a production-grade foundation for an enterprise AI operations platform (multi-tenant RAG, strict LLM structured outputs, authenticated MCP tools, and multi-cloud IaC) maintainable by a lean team without unnecessary operational sprawl.

## Decision

1. **Application runtime & language:** Node.js 26 (Active LTS) with TypeScript strict mode (`strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `erasableSyntaxOnly`), **Zod v4** for runtime validation and JSON Schema generation at LLM/API boundaries, **Biome** for linting/formatting, and **Vitest** for testing.
2. **Unified datastore:** **PostgreSQL 17 + `pgvector` 1.0** (+ `pg_trgm` / `unaccent`) handling relational tenant/RBAC metadata, full-text search, and HNSW vector similarity in a single transactional engine.
3. **Infrastructure as Code:** **OpenTofu** (MPL-2.0) targeting **AWS** first (`hashicorp/aws ~> 6.0`) with mandatory FinOps `default_tags`, validated by `tflint`, `trivy`, and `gitleaks` in CI.
4. **Toolchain reproducibility:** Unified version pinning via `mise.toml` across local macOS environments and GitHub Actions.

## Alternatives Considered

- **Python (FastAPI + Pydantic + uv):** Strong ML ecosystem, but introduces a second language/toolchain when no custom model training is in scope (v1 Non-Goal). Python workers can still be added later under `services/` if ML workloads arise.
- **Dedicated vector database (Pinecone / Qdrant / Weaviate):** Adds synchronization lag, extra cost, and cross-store RBAC/tenant isolation complexity premature at v1 scale (<10M vectors).
- **HashiCorp Terraform (BSL 1.1):** Functionally equivalent HCL ecosystem, but OpenTofu avoids BSL licensing constraints while remaining drop-in compatible with Terraform providers.

## Consequences

- **Positive:** Single transactional security boundary for tenant/RBAC filtering + vector retrieval; fast CI feedback loop; strict runtime contracts on non-deterministic LLM outputs; FinOps attribution enforced from day one.
- **Trade-offs:** Heavy Python-only ML libraries require a dedicated service later; TypeScript 7.x native compiler compatibility with legacy JS-API linters is avoided by standardizing on Biome.
