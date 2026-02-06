# Nome del container temporaneo
CONTAINER_NAME=php-runner

# Immagine PHP già presente sul sistema
IMAGE=php:8.2-cli

# UID e GID locali
UID_LOCAL=$(shell id -u)
GID_LOCAL=$(shell id -g)

# Comando PHP da eseguire
PHP_CMD=php index.php

# Esegue index.php con user locale
run:
	docker run --rm -it \
          --name $(CONTAINER_NAME) \
          -u $(UID_LOCAL):$(GID_LOCAL) \
          -v $(PWD):/app \
          -w /app \
          $(IMAGE) \
          $(PHP_CMD)

# Entra nella shell del container con user locale
shell:
	docker run --rm -it \
          --name $(CONTAINER_NAME) \
          -u $(UID_LOCAL):$(GID_LOCAL) \
          -v $(PWD):/app \
          -w /app \
          $(IMAGE) \
          /bin/sh

# Esegue un comando PHP arbitrario
exec:
	docker run --rm -it \
          -u $(UID_LOCAL):$(GID_LOCAL) \
          -v $(PWD):/app \
          -w /app \
          $(IMAGE) \
          php $(cmd)

