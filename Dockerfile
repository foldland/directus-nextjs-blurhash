####################################################################################################
## Build Packages

FROM ghcr.io/pnpm/pnpm:12@sha256:8a5af8c53326884c96ba3a339db7df8e8f80da63e2fb5518100924b73129a9ff AS build
COPY . /extensions
WORKDIR /extensions/packages/directus-extensions

RUN --mount=type=cache,id=pnpm,target=/var/cache/pnpm \
    pnpm install --store-dir /var/cache/pnpm --frozen-lockfile &&\
    pnpm run build

####################################################################################################
## Create Production Image
FROM docker.io/directus/directus:12.7@sha256:f197911d949a37d882f781b0381955b851c86625435014cd67bdaf3eabcff2a7 AS directus

COPY --chown=node:node \
    --from=build /extensions/dist /directus/extensions/@foldland-directus-nextjs-blurhash/dist
COPY --chown=node:node \
    --from=build /extensions/package.json /directus/extensions/@foldland-directus-nextjs-blurhash/package.json
