FROM ghcr.io/dockhippie/alpine:3.25@sha256:98dfecf28e742ac74f5d41d517ec3d42dec592a76c2ab4a3a54c6a4567e42110
ENTRYPOINT [""]

# renovate: datasource=npm depName=auto-changelog
ENV AUTO_CHANGELOG_VERSION=2.7.0

RUN apk update && \
  apk upgrade && \
  apk add nodejs npm git && \
  npm install --global \
    auto-changelog@${AUTO_CHANGELOG_VERSION} && \
  rm -rf /var/cache/apk/*
