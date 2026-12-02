FROM php:8.3-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends libonig-dev libpq-dev \
    && docker-php-ext-install -j"$(nproc)" mbstring pdo_mysql pdo_pgsql opcache \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
COPY . /var/www/html
COPY docker/render-entrypoint.sh /usr/local/bin/fixit-render-entrypoint

RUN chmod +x /usr/local/bin/fixit-render-entrypoint \
    && chown -R www-data:www-data /var/www/html

ENV PORT=10000
EXPOSE 10000

ENTRYPOINT ["fixit-render-entrypoint"]
