#!/bin/ash
set -e

# Defaults to an app server
role=${CONTAINER_ROLE:-app}

if [ "$role" = "horizon" ]; then
    # Run horizon
    php artisan horizon
elif [ "$role" = "scheduler" ]; then
    # Run scheduler
    while true; do
        php artisan schedule:run --verbose --no-interaction
        sleep 60
    done
elif [ "$role" = "app" ]; then
    # Run app
    php-fpm
else
    echo "Unknown container role: $role"
    exit 1
fi
