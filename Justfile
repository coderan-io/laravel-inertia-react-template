mod app
mod frontend

up *args:
  docker compose up -d {{args}}

down:
    docker compose down
