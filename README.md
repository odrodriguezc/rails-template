# README

Containerized Ruby on Rails app with PostgreSQL using Docker Compose.

---

## Ruby version

- **Ruby:** 3.4
- **Rails:** 8.x

---

## System dependencies

- **Docker** (Desktop on Windows/macOS; Engine on Linux)
- **Docker Compose v2**
- **Git**

> No local Ruby/PostgreSQL required on the host.

---

## Configuration (Docker environment — step by step)

### 1) Build and start containers
```bash
docker compose up --build
# add -d to run in background:
# docker compose up --build -d
```

### 2) Open a shell in the Rails container
```bash
docker compose exec -it web bash
```

### 3) Initialize the Rails app (first time only)
If this repository does **not** already contain a Rails app:
```bash
rails new . --database=postgresql
bundle install
```

### 4) Configure `config/database.yml`
Use environment variables (no secrets in source):
```yml
default: &default
  adapter: postgresql
  encoding: unicode
  host: <%= ENV.fetch("DB_HOST") %>
  port: <%= ENV.fetch("DB_PORT", 5432) %>
  username: <%= ENV.fetch("DB_USERNAME") %>
  password: <%= ENV.fetch("DB_PASSWORD") %>
  pool: 5

development:
  <<: *default
  database: <%= ENV.fetch("DB_NAME") %>

test:
  <<: *default
  database: <%= ENV.fetch("DB_NAME_TEST", "app_test") %>
```

### 5) Start the Rails server (if not started by Compose)
```bash
docker compose up 
```
visit http://localhost:3000

---

## Database creation
```bash
docker compose exec -it web bash
bin/rails db:create
```

---

## Database initialization
```bash
bin/rails db:migrate
bin/rails db:seed   # optional if you have seeds
```

---

## Pg Amdin
visit http://localhost:5050/browser/ and set credentials 



## How to run the test suite
*(empty)*

---

## Services (job queues, cache servers, search engines, etc.)
*(empty)*

---

## Deployment instructions
*(empty)*

---

## Daily commands
```bash
# start / rebuild
docker compose up
docker compose up --build

# stop / restart
docker compose stop
docker compose restart web

# logs
docker compose logs -f web
docker compose logs -f db

# shell
docker compose exec -it web bash

# one-off rails tasks
docker compose run --rm web bin/rails db:migrate
docker compose run --rm web bin/rails about
```

---

## Windows Git configuration (avoid noisy diffs)
Ignore permission bit changes and normalize line endings when working across Windows/WSL/Linux.

```bash
# ignore chmod changes (global)
git config --global core.fileMode false

# optional: per-repo instead of global
# git config core.fileMode false
```

Line endings:
```bash
# Windows host Git
git config --global core.autocrlf true

# Linux/macOS/WSL
git config --global core.autocrlf input
```

`.gitattributes` (commit to the repo):
```
* text=auto
*.sh text eol=lf
*.rb text eol=lf
*.bat text eol=crlf
```

---

## Troubleshooting

---

## Avoiding Errors During Docker Build

If you are setting up the project for the first time and do not have a `Gemfile` or `Gemfile.lock`, you can create default versions to avoid errors during the Docker build process:

1. Create a default `Gemfile`:
   ```bash
   echo "source 'https://rubygems.org'\ngem 'rails'" > Gemfile
   ```

2. Create an empty `Gemfile.lock`:
   ```bash
   touch Gemfile.lock
   ```

These files ensure that the `COPY Gemfile Gemfile.lock /app/` step in the `Dockerfile` does not fail. Once the Rails app is initialized, these files will be replaced with the actual versions.
