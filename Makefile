# For Juniperium

PYTHON := python3
PIP := pip3
PYINSTALLER := pyinstaller

APP_NAME := Juniperium
VERSION_NUM := 0.1.0
RELEASE := -r0

VERSION := $(VERSION_NUM)$(RELEASE)

SRC := \
	src/main.py \
	src/browser.py \
	src/config.py

MAIN := src/main.py

DIST := dist
BUILD := build

.PHONY: all run install-deps install-pyinstaller \
        check clean help version build build-clean

all: build

run:
	$(PYTHON) $(MAIN)

install-deps:
	$(PIP) install -r requirements.txt --break-system-packages

install-pyinstaller:
	$(PIP) install pyinstaller --break-system-packages

check:
	$(PYTHON) -m py_compile $(SRC)

build:
	$(PYINSTALLER) \
		--name "$(APP_NAME)" \
		--onefile \
		$(MAIN)

build-clean:
	$(PYINSTALLER) \
		--name "$(APP_NAME)" \
		--onefile \
		--clean \
		$(MAIN)

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	rm -rf $(BUILD) $(DIST) $(APP_NAME).spec

version:
	@echo "$(APP_NAME) $(VERSION)"

help:
	@echo "$(APP_NAME) $(VERSION)"
	@echo "Available targets:"
	@echo "  make run               - Run Juniperium"
	@echo "  make install-deps      - Install dependencies"
	@echo "  make install-pyinstaller - Install PyInstaller"
	@echo "  make check             - Check Python syntax"
	@echo "  make build             - Build executable"
	@echo "  make build-clean       - Clean PyInstaller build"
	@echo "  make clean             - Remove build/cache files"
	@echo "  make version           - Display version"
	@echo "  make help              - Show this help"