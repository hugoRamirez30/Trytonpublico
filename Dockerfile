FROM tryton/tryton:latest

# Variables de entorno para conectar la DB (Railway las define)
ENV DB_HOST=${DB_HOST}
ENV DB_NAME=${DB_NAME}
ENV DB_USER=${DB_USER}
ENV DB_PASSWORD=${DB_PASSWORD}

# Copia el archivo de configuración
COPY trytond.conf /etc/trytond.conf

# Crea el directorio de datos de Tryton
RUN mkdir -p /var/lib/trytond

# Comando para inicializar la base y arrancar el servidor
CMD ["sh", "-c", "trytond-admin -c /etc/trytond.conf --all && trytond -c /etc/trytond.conf"]
