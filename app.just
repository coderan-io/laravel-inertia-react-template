docker-compose-app-exec := "docker compose exec app"

composer *args:
  {{docker-compose-app-exec}} composer {{args}}

artisan *args:
  {{docker-compose-app-exec}} php artisan {{args}}

analyze:
  {{docker-compose-app-exec}} ./vendor/bin/phpstan --memory-limit=-1

lint:
    {{docker-compose-app-exec}} ./vendor/bin/pint

reseed:
    {{docker-compose-app-exec}} php artisan migrate:fresh
    {{docker-compose-app-exec}} php artisan db:seed
