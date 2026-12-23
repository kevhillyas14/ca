FROM php:8.4-apache

RUN docker-php-ext-install mysqli pdo_mysql
RUN a2enmod rewrite

COPY . /var/www/html/

# Apache doit écouter sur le port fourni par Render
RUN sed -i 's/80/${PORT}/g' /etc/apache2/ports.conf /etc/apache2/sites-available/000-default.conf
ENV PORT=10000
