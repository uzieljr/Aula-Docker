# Aula Docker: Dockerfile e Docker Compose

Projeto simples para demonstrar uma pagina HTML servida por Apache dentro de um container.

## Estrutura

```text
.
|-- Dockerfile
|-- docker-compose.yml
`-- html
    `-- index.html
```

## Build da imagem com Dockerfile

```bash
docker build -t seu-usuario-dockerhub/aula-apache:1.0 .
```

## Envio para o Docker Hub

```bash
docker login
docker push seu-usuario-dockerhub/aula-apache:1.0
```

Troque `seu-usuario-dockerhub` pelo seu usuario real do Docker Hub.

## Teste manual da imagem

```bash
docker run --name aula-apache -p 8080:80 seu-usuario-dockerhub/aula-apache:1.0
```

## Execucao com Docker Compose

```bash
docker compose up
```

Acesse:

```text
http://localhost:8080
```

Para parar:

```bash
docker compose down
```

## O que explicar na aula

- `FROM ubuntu:24.04`: comeca de uma imagem Linux generica, sem Apache pronto.
- `RUN apt-get update`: atualiza a lista de pacotes disponiveis.
- `RUN apt-get install`: instala o Apache dentro da imagem.
- `COPY html/ /var/www/html/`: copia o site para a pasta padrao do Apache.
- `EXPOSE 80`: documenta a porta usada pela aplicacao dentro do container.
- `CMD ["apachectl", "-D", "FOREGROUND"]`: mantem o Apache rodando como processo principal.
- `image`: informa qual imagem pronta o Compose deve baixar e executar.
- `ports: "8080:80"`: conecta a porta `8080` do computador na porta `80` do container.
