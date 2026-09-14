FROM php:8.2-apache

COPY src/ /var/www/html/
COPY flag.txt /var/www/html/flag.txt

# keep uploaded/working dirs tidy
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80