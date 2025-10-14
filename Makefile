.PHONY: bootstrap server.install server.run server.test server.lint mobile.create mobile.run mobile.test mobile.gen api.schema api.client

bootstrap: ## one-time local setup
	python3 -m venv venv || true
	. venv/bin/activate && pip install -U pip
	@echo "Bootstrap placeholders created. Next: make server.install && make mobile.create"

server.install:
	cd server && python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements/base.txt -r requirements/dev.txt

server.run:
	cd server && . .venv/bin/activate && python manage.py runserver 0.0.0.0:8000

server.test:
	cd server && . .venv/bin/activate && pytest -q

server.lint:
	cd server && . .venv/bin/activate && ruff . && black --check .

mobile.create:
	cd mobile && flutter create kaigo_app || true

mobile.run:
	cd mobile/kaigo_app && flutter run

mobile.test:
	cd mobile/kaigo_app && flutter test

mobile.gen:
	cd mobile/kaigo_app && flutter pub run build_runner build --delete-conflicting-outputs

api.schema:
	cd server && . .venv/bin/activate && python manage.py spectacular --file ../docs/api/openapi.yaml

api.client:
	@echo "Client generation step will use OpenAPI -> Dart generator (todo)."
