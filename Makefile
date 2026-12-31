.PHONY: up down db-reset db-psql install lint fmt typecheck test infra-check security check

COMPOSE := docker compose $(if $(wildcard .env),--env-file .env) -f infra/docker/compose.local.yml
TOFU_STACKS := infra/tofu/bootstrap infra/tofu/envs/dev

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

db-reset:
	$(COMPOSE) down -v
	$(COMPOSE) up -d

db-psql:
	psql "$${DATABASE_URL:-postgresql://sentinel:sentinel_dev_password@127.0.0.1:5432/sentinel_ops}"

install:
	pnpm --dir services/api install --frozen-lockfile

lint:
	pnpm --dir services/api run lint

fmt:
	pnpm --dir services/api run fmt

typecheck:
	pnpm --dir services/api run typecheck

test:
	pnpm --dir services/api run test

infra-check:
	tofu fmt -check -recursive infra/tofu
	@set -e; for dir in $(TOFU_STACKS); do         echo "==> Validating $$dir";         tofu -chdir=$$dir init -backend=false;         tofu -chdir=$$dir validate;         tflint --chdir=$$dir;     done
	trivy config --exit-code 1 infra/tofu

security:
	gitleaks detect --source . --no-git

check: lint typecheck test infra-check security
