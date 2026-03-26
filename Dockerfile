FROM node:24-slim AS node_source

FROM ubuntu:24.04 AS base

COPY --from=node_source /usr/local /usr/local
RUN ldconfig

FROM base AS dev

USER ubuntu

CMD ["sleep", "infinity"]

FROM base AS prod

COPY --chown=ubuntu:ubuntu . /app/
WORKDIR /app

USER ubuntu

RUN npm ci

CMD ["node", "app.js"]