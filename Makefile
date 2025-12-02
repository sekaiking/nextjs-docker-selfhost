# Simple Makefile for managing the stack

.PHONY: deploy logs ssh down

deploy:
	@echo "🚀 Deploying..."
	docker compose up -d --build
	@echo "✅ Deployed! Your app is running."

logs:
	@echo "🔍 Following logs..."
	docker compose logs -f

ssh:
	@echo "🔌 Connecting to container..."
	docker exec -it my-next-app /bin/sh

down:
	@echo "🛑 Stopping containers..."
	docker compose down
