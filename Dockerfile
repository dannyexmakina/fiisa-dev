# syntax=docker/dockerfile:1
FROM golang:1.26-trixie AS go

FROM go AS build
ARG FIISA_CORE_VERSION=v0.1.0
ARG FIISA_SUBCOMMAND_VERSION=v0.1.0
ENV GOBIN=/out
RUN go install "github.com/dannyexmakina/fiisa-core/cmd/fiisa@$FIISA_CORE_VERSION"
RUN go install "github.com/dannyexmakina/fiisa-subcommand/cmd/fiisa-subcommand@$FIISA_SUBCOMMAND_VERSION"

FROM node:24-trixie-slim AS node

FROM rust:1-slim-trixie AS rust

FROM python:3.14-slim-trixie
RUN apt-get update \
	&& apt-get install -y --no-install-recommends ca-certificates gcc git libc6-dev libstdc++6 \
	&& rm -rf /var/lib/apt/lists/*
COPY --from=go /usr/local/go /usr/local/go
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
	&& ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx
COPY --from=rust /usr/local/rustup /usr/local/rustup
COPY --from=rust /usr/local/cargo /usr/local/cargo
ENV RUSTUP_HOME=/usr/local/rustup \
	CARGO_HOME=/usr/local/cargo \
	GOPATH=/go \
	PATH=/go/bin:/usr/local/go/bin:/usr/local/cargo/bin:$PATH
COPY --from=build /out/ /usr/local/bin/
WORKDIR /work
CMD ["bash"]
