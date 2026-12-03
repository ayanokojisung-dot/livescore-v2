FROM php:8.3-apache

WORKDIR /var/www/html

COPY --chown=www-data:www-data public/ ./
COPY --chown=www-data:www-data src/ /var/www/src/
COPY --chown=www-data:www-data data/ /var/www/data/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD ["php", "-r", "$headers = @get_headers('http://127.0.0.1/health.php'); exit(is_array($headers) && strpos($headers[0], '200') !== false ? 0 : 1);"]
