PYTHON ?= python
VENV := .venv

ifeq ($(OS),Windows_NT)
    VENV_PYTHON := $(VENV)\Scripts\python
    RM := rmdir /s /q
else
    VENV_PYTHON := $(VENV)/bin/python
    RM := rm -rf
endif

IMAGE := cse636-starter

.PHONY: setup test run docker-build docker-run clean

setup:
	$(PYTHON) -m venv $(VENV)
	$(VENV_PYTHON) -m pip install --upgrade pip
	$(VENV_PYTHON) -m pip install -r requirements.txt

test:
	$(VENV_PYTHON) -m pytest -q

run:
	$(VENV_PYTHON) -m app.main

docker-build:
	docker build -t $(IMAGE) .

docker-run:
	docker run --rm -p 8000:8000 $(IMAGE)

clean:
	-$(RM) $(VENV)
	-$(RM) .pytest_cache