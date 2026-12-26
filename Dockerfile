FROM php:8.3-apache
RUN docker-php-ext-install mysqli
COPY index.php health.php RESPONSE_DELAY /var/www/html/
