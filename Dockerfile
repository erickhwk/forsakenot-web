FROM php:8.2-apache

# Install dependencies and PHP extensions
RUN apt-get update && apt-get install -y \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libzip-dev \
    zip \
    unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd mysqli pdo_mysql zip

# Enable Apache mod_rewrite for MyAAC routing
RUN a2enmod rewrite

# Install Node.js, NPM, and Composer
RUN apt-get update && apt-get install -y nodejs npm
COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer

# Copy custom php.ini if needed, or set recommended settings
RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"

# Set working directory to apache root
WORKDIR /var/www/html

# Adjust permissions for Apache
RUN chown -R www-data:www-data /var/www/html
