# syntax=docker/dockerfile:1.5

FROM rust:alpine AS builder

RUN apk add --no-cache build-base musl-dev openssl-dev pkgconfig

# Cache cargo registry and build artifacts
WORKDIR /build
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    --mount=type=cache,target=/usr/local/cargo/git \
    cargo install fastcgi-healthcheck

FROM alpine:3.20

RUN apk add --no-cache ca-certificates \
    && addgroup -S app \
    && adduser -S -G app app

COPY --from=builder /usr/local/cargo/bin/fastcgi-healthcheck /usr/local/bin/fastcgi-healthcheck

USER app
ENTRYPOINT ["/usr/local/bin/fastcgi-healthcheck"]
