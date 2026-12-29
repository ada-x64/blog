set export
set dotenv-load
TYPST_FEATURES:="bundle,html"
TYPST_ROOT:="./src/typst"

SHOW_DRAFTS := env("SHOW_DRAFTS", "false")

alias c := build
alias compile := build

clean:
    #!/bin/bash
    rm -rf \
        ./src/typst/blog/{_posts,index,main}.typ \
        ./src/typst/blog/.cache \
        ./out ./bin

build:
    bun ./scripts/build.mts

dev:
    bun run vite

# Run the dev server and expose it to the tailnet for development over SSH.
# Vite stays bound to localhost; `tailscale serve` proxies it for the life of
# this recipe.
dev-remote port="10030" vite_port="3040":
    #!/usr/bin/env bash
    set -Eeuo pipefail

    cleanup() {
        tailscale serve --http={{port}} off >/dev/null 2>&1 || true
    }
    trap cleanup EXIT INT TERM

    if ! tailscale serve --bg --http={{port}} http://localhost:{{vite_port}} >/dev/null; then
        echo "tailscale serve failed. Run 'sudo tailscale set --operator=\$USER' once to allow it without sudo." >&2
        exit 1
    fi

    host=$(tailscale status --self --json | jq -r '.Self.DNSName | rtrimstr(".")')
    echo "Serving on http://$host:{{port}}"

    VITE_OPEN=false VITE_PORT={{vite_port}} bun run vite

check:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    bunx biome check ./scripts ./src/ ./vite.config.mts ./package.json
    typstyle --check ./src/typst ./resume

format:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    bunx biome format --write ./src ./scripts
    bunx biome lint --write ./src ./scripts
    typstyle --inplace ./src/typst

_generate_blog_idx changed="":
    bun ./scripts/generate-blog-idx.ts
