FROM node:24-bookworm-slim@sha256:115c0283a4266dd3efe6c0cd3841738842d8fd66fb8b4fd2eebbaee2ff7d27b8

ENV DEV=false

WORKDIR /app

COPY package* ./
RUN npm ci

COPY . .
ENTRYPOINT [ "/bin/bash", "/app/entrypoint.sh" ]