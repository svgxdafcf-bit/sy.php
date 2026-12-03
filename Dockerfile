FROM php:8.4-apache

RUN groupadd -g 1001 fm \
    && useradd -u 1001 -g 1001 -m -s /bin/bash fm

RUN apt-get update && apt-get install -y --no-install-recommends \
        libzip-dev libpng-dev libjpeg-dev libfreetype6-dev libonig-dev libpq-dev \
        unzip tar openssh-client procps \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" mysqli pdo pdo_mysql pdo_pgsql zip gd mbstring \
    && a2enmod rewrite headers \
    && rm -rf /var/lib/apt/lists/*

COPY docker/local-dev-paused.php /usr/local/share/fm-local-dev-paused.php
COPY docker/php.ini /usr/local/etc/php/conf.d/zz-fm.ini
COPY docker/apache-fm.conf /etc/apache2/conf-available/fm.conf
COPY docker/entrypoint.sh /usr/local/bin/fm-entrypoint
RUN a2enconf fm && chmod +x /usr/local/bin/fm-entrypoint

WORKDIR /var/www/html
EXPOSE 80
ENTRYPOINT ["fm-entrypoint"]
CMD ["apache2-foreground"]
