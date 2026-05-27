# Imagem base generica: nao e uma imagem pronta de Apache.
# A aula mostra o processo de instalar e configurar o servidor web.
FROM ubuntu:24.04

# Evita perguntas interativas durante a instalacao dos pacotes.
ENV DEBIAN_FRONTEND=noninteractive

# 1. Atualiza a lista de pacotes.
# 2. Instala o Apache.
# 3. Remove caches do apt para deixar a imagem menor.
RUN apt-get update \
    && apt-get install -y --no-install-recommends apache2 ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Remove a pagina padrao do Apache e copia o projeto HTML da aula.
RUN rm -rf /var/www/html/*
COPY html/ /var/www/html/

# Ajusta permissoes basicas dos arquivos servidos pelo Apache.
RUN chown -R www-data:www-data /var/www/html \
    && find /var/www/html -type d -exec chmod 755 {} \; \
    && find /var/www/html -type f -exec chmod 644 {} \;

# Documenta que o container escuta na porta HTTP padrao.
EXPOSE 80

# Mantem o Apache em primeiro plano, como processo principal do container.
CMD ["apachectl", "-D", "FOREGROUND"]
