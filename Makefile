MAIN_PACKAGE_PATH = ./cmd/server/
BINARY_NAME = main
BUILD_DIR = ./bin
TEMP_DIR = ./tmp

.PHONY: help
help:
	@echo "Usage:"
	@sed -n 's/^##//p' ${MAKEFILE_LIST} | column -t -s ':' | sed -e 's/^/ /'

## build: build the application
.PHONY: build
build:
	@mkdir -p ${BUILD_DIR}
	go build -o ${BUILD_DIR}/${BINARY_NAME} ${MAIN_PACKAGE_PATH}

## dev: run the application
.PHONY: dev
dev:
	@echo "Starting in development mode..."
	@air || go run cmd/server/main.go

.PHONY: confirm
confirm:
	@echo -n 'Are you sure [y/N] ' && read ans && [ $${ans:-N} = y ]

## clean: clean up the build binaries
.PHONY: clean
clean: confirm
	@echo "Cleaning up build binaries..."
	@rm -rf ${BUILD_DIR}