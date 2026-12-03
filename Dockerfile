# Image officielle PHP 8.3 avec Apache
FROM php:8.3-apache

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION} \
    APACHE_DOCUMENT_ROOT=/var/www/html/public

# Redirige la racine Apache vers public/ (sans exposer src/ ni data/ en HTTP)
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/*.conf \
    /etc/apache2/apache2.conf \
    /etc/apache2/conf-available/*.conf

WORKDIR /var/www/html

# Copie uniquement les dossiers necessaires a l'execution
COPY public/ ./public/
COPY src/ ./src/
COPY data/ ./data/

# Donne a Apache (www-data) le droit d'ecrire dans data/ (matchs.json)
RUN chown -R www-data:www-data /var/www/html/data

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -fsS http://localhost/health.php || exit 1
