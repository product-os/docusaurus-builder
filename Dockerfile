FROM node:26-bookworm-slim@sha256:91800df00693b328158b9ed5ed77eb28d63afdba500fed37789eed57dc17e214

ENV DEV=false

WORKDIR /app

COPY package* ./
RUN npm ci

COPY . .
ENTRYPOINT [ "/bin/bash", "/app/entrypoint.sh" ]