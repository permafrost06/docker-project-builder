# Stage 1: git checkout
FROM php:cli-alpine

RUN apk add git
RUN apk add nodejs
RUN apk add npm
RUN apk add bash

RUN npm install -g pnpm

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

RUN mkdir -p $(pnpm store path)

COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer

WORKDIR /src

COPY build.sh /usr/local/bin/build.sh
COPY project-build.sh /usr/local/bin/project-build.sh

RUN chmod +x /usr/local/bin/build.sh /usr/local/bin/project-build.sh

ENTRYPOINT ["build.sh"]
