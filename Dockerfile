# syntax=docker/dockerfile:1
FROM node:26-alpine AS pnpm
COPY --from=ghcr.io/pnpm/pnpm:12-alpine /opt/pnpm /opt/pnpm
RUN for bin in pnpm pn pnpx pnx; do ln -s "/opt/pnpm/$bin" "/usr/local/bin/$bin"; done
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

WORKDIR /app

FROM pnpm AS builder

RUN apk add --no-cache git

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm fetch
RUN pnpm install --offline --frozen-lockfile
COPY .env.example .env

COPY . .

RUN pnpm run prepare
RUN pnpm run build

FROM pnpm AS prod-deps

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm fetch --prod
RUN pnpm install --offline --frozen-lockfile --prod

FROM node:26-alpine AS runtime

WORKDIR /app

ENV NODE_ENV=production

COPY --from=builder --chown=node:node /app/build ./build
COPY --from=prod-deps --chown=node:node /app/node_modules ./node_modules
COPY --from=builder --chown=node:node /app/static ./static
COPY --chown=node:node package.json ./

EXPOSE 3000

USER node

CMD ["node", "./build"]