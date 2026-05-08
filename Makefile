.PHONY: install run migrate test lint clean

install:
	uv sync

run:
	uv run python manage.py runserver

migrate:
	uv run python manage.py makemigrations
	uv run python manage.py migrate

test:
	uv run pytest --cov=apps --cov-report=html

lint:
	uv run ruff check paroles/
	uv run ruff format paroles/

shell:
	uv run python manage.py shell

clean:
	find . -type f -name '*.pyc' -delete
	find . -type d -name '__pycache__' -delete

docker-up:
	docker-compose up -d

docker-down:
	docker-compose down