docker-compose-frontend-exec := "docker compose exec frontend"
docker-compose-frontend-run := "docker compose run frontend"

npm *args:
    {{docker-compose-frontend-exec}} npm {{args}}

# We want to be able to run install without having to worry whether the
# container is running or not, thus the run instead of the exec
install *args:
    {{docker-compose-frontend-run}} npm install {{args}}

logs:
    docker compose logs -f frontend

lint:
    {{docker-compose-frontend-exec}} npm run lint
