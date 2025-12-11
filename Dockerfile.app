ARG BASE_IMAGE=ghcr.io/coderan-io/php-fpm:v3.0.0

FROM $BASE_IMAGE AS builder

RUN apk add git

# Enable PHP error logging
RUN echo "error_log = /proc/self/fd/2" >> /usr/local/etc/php/conf.d/docker-php-error-logging.ini && \
    echo "log_errors = On" >> /usr/local/etc/php/conf.d/docker-php-error-logging.ini

# Add docker php ext repo
ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

# Install php extensions
RUN chmod +x /usr/local/bin/install-php-extensions && \
    install-php-extensions mbstring pgsql zip exif pcntl gd memcached redis ldap opcache pdo_pgsql bcmath

# Enable opcache
RUN echo "opcache.enable=0" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.enable_cli=1" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.memory_consumption=128" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.interned_strings_buffer=8" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.max_accelerated_files=4000" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.revalidate_freq=60" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.fast_shutdown=1" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini && \
    echo "opcache.validate_timestamps=0" >> /usr/local/etc/php/conf.d/docker-php-ext-opcache.ini

# Set FPM process manager configuration
RUN sed -i "s/pm = dynamic/pm = static/g" /usr/local/etc/php-fpm.d/www.conf && \
    sed -i "s/pm.max_children = 5/pm.max_children = 20/g" /usr/local/etc/php-fpm.d/www.conf && \
    sed -i "s/;pm.max_requests = 500/pm.max_requests = 1000/g" /usr/local/etc/php-fpm.d/www.conf

# Set user ID of www-data to 1000 to match host user
RUN sed -ie 's/www-data:x:82:82:/www-data:x:1000:1000:/' /etc/passwd && \
    chown -R www-data:www-data /var/www /home/www-data

# Install composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

COPY --chmod=755 docker/app/entrypoint.sh /usr/local/bin/entrypoint.sh

WORKDIR /var/www/html

USER www-data

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
