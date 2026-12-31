# RFC-001: SentinelOps Core Architecture

- **Status:** Draft
- **Author:** Mathieu Escos
- **Created:** 2026-12-31

## 1. Problem & Business Context
B2B organizations struggle to move AI support and operations agents from prototype to production due to four recurring blockers:
1. Cross-tenant or cross-role data leakage in RAG pipelines.
2. Uncontrolled tool execution without human-in-the-loop guardrails.
3. Absence of automated evaluation (Evals) to prevent silent regressions on model or prompt updates.
4. Security, observability, and cloud deployment gaps blocking CISO sign-off.

SentinelOps is a reference production platform solving these four constraints end-to-end.

## 2. Goals & Non-Goals
### Goals (v1)
- Strict multi-tenant isolation (`tenant_id`) + RBAC (`viewer`, `operator`, `admin`) enforced **before** LLM generation.
- Hybrid retrieval (PostgreSQL full-text search / BM25 + `pgvector`) with mandatory source citations.
- Strict runtime schema validation (Zod v4) at every external and LLM boundary.
- Authenticated MCP server exposing business actions with human approval on high-risk actions.
- Automated CI Eval gate (Recall@k, faithfulness, prompt-injection red-team).
- Reproducible multi-cloud OpenTofu (HCL) deployments (AWS primary, GCP & Azure ports) with FinOps tagging and OpenTelemetry tracing.

### Explicit Non-Goals (v1)
- Custom LLM training or fine-tuning.
- Building a full-featured CRM or ticketing UI (external systems are integrated via signed webhooks & MCP).
- Multi-region active-active replication.

## 3. Multi-Tenancy & RBAC Model
| Role | Document Access (`public_internal`) | Document Access (`restricted`) | Document Access (`admin_only`) | MCP Write Actions |
| :--- | :---: | :---: | :---: | :---: |
| `viewer` | Read | No | No | No |
| `operator` | Read | Read | No | Propose (HITL required) |
| `admin` | Read/Write | Read/Write | Read/Write | Approve & Execute |

## 4. High-Level Architecture
```mermaid
flowchart LR
    Client[Client / Demo UI] -->|OIDC JWT| API[TypeScript API: Node.js + Zod]
    CRM[External CRM Webhook] -->|HMAC + Idempotency| API
    API --> DB[(PostgreSQL 17 + pgvector)]
    API --> Worker[Async Ingestion Worker]
    API --> Agent[Agent Orchestrator + FinOps Router]
    Agent -->|RBAC-filtered Retrieval| DB
    Agent -->|Authenticated Tools| MCP[MCP Server: TypeScript SDK]
    Agent --> LLM[Cloud LLM Provider: Bedrock / Vertex / Azure OpenAI]
    API & Agent & MCP --> OTel[OpenTelemetry Collector]
