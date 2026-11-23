# YAML
# Indicar que imagen vamos a utilizar
FROM php:8.3-apache

# Copiar el proyecto a la carpeta 
COPY . /var/www/html/

# Asignar permisos
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html
    
# Exponer el puerto 80 del contenedor
EXPOSE 80