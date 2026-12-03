FROM php:8.3-apache

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION} \
    APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/*.conf \
    /etc/apache2/apache2.conf \
    /etc/apache2/conf-available/*.conf

WORKDIR /var/www/html

COPY public/ ./public/
COPY src/ ./src/
COPY data/ ./data/

RUN chown -R www-data:www-data /var/www/html/data

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["php", "-r", "$headers = @get_headers('http://127.0.0.1/health.php'); exit(is_array($headers) && strpos($headers[0], '200') !== false ? 0 : 1);"]

CMD ["apache2-foreground"]
