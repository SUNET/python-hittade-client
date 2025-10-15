SOURCE=src
PYTHON=$(shell which python)
UV=$(shell which uv)

test:
	$(UV) run pytest --log-cli-level DEBUG

reformat:
	# sort imports and remove unused imports
	ruff check --select F401,I --fix
	# reformat
	ruff format
	# make an extended check with rules that might be triggered by reformat
	ruff check --config ruff-extended.toml

typecheck:
	mypy --install-types --non-interactive --pretty --ignore-missing-imports --warn-unused-ignores $(SOURCE)

build: clean
	$(UV) build

clean:
	rm -rf dist/ build/ *.egg-info src/*.egg-info
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
