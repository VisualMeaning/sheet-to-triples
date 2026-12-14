.PHONY: test lint fix check coverage install lock all

DIR = sheet_to_triples/

RUN = uv run --locked

all: install check

lock:
	uv lock

install:
	uv sync --locked

check: lint test

test:
	$(RUN) python -m unittest discover .

lint:
	$(RUN) python -m ruff check $(DIR)

fix:
	$(RUN) python -m ruff check $(DIR) --fix

LIB := $(shell find $(DIR) -name "*.py")

.coverage: $(LIB)
	$(RUN) coverage run --source . -m unittest discover .

coverage: .coverage
	$(RUN) coverage report -m
