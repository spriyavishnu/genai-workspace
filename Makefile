.PHONY: up down logs ps reset db-shell lint typecheck test secret-scan

up:
	docker compose up -d

down:
	docker compose down

logs:
	docker compose logs -f postgres

ps:
	docker compose ps

reset:
	docker compose down -v
	docker compose up -d

db-shell:
	docker compose exec postgres psql -U workspace -d workspace

lint:
	cd api && ruff check . || true
	cd web && npm run lint || true

typecheck:
	cd api && mypy . || true
	cd web && npm run typecheck || true

test:
	cd api && pytest || true
	cd web && npm test -- --run || true

secret-scan:
	gitleaks detect --source . --verbose --no-git