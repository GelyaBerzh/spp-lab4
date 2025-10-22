FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Устанавливаем пакеты
RUN apt-get update && \
    apt-get install -y nginx postgresql postgresql-contrib supervisor && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Настройка PostgreSQL
RUN service postgresql start && \
    su - postgres -c "psql -c \"CREATE USER labuser WITH PASSWORD 'labpass';\"" && \
    su - postgres -c "createdb -O labuser labdb"

# Копируем готовый HTML-файл (он уже в UTF-8!)
COPY index.html /var/www/html/index.html

# Конфигурация Supervisor
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

EXPOSE 80 5432

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]