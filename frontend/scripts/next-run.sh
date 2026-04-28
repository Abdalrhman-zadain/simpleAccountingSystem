#!/bin/bash

# Exit on error
set -e

MODE="${1:?Mode is required (dev, build, or start)}"

# Validate mode
if [[ ! "$MODE" =~ ^(dev|build|start)$ ]]; then
  echo "Invalid mode: $MODE"
  echo "Valid modes: dev, build, start"
  exit 1
fi

FRONTEND_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEV_NEXT_DIR="$FRONTEND_ROOT/.next-dev"
BUILD_NEXT_DIR="$FRONTEND_ROOT/.next"
NEXT_CLI="$FRONTEND_ROOT/node_modules/next/dist/bin/next"

# Function to remove .next artifacts
reset_next_artifacts() {
  local target_dir="$1"
  
  if [[ -d "$target_dir" ]]; then
    rm -rf "$target_dir"
  fi
}

case "$MODE" in
  dev)
    reset_next_artifacts "$DEV_NEXT_DIR"
    export NEXT_DIST_DIR=".next-dev"
    node "$NEXT_CLI" dev
    ;;
  build)
    reset_next_artifacts "$BUILD_NEXT_DIR"
    export NEXT_DIST_DIR=".next"
    node "$NEXT_CLI" build
    ;;
  start)
    export NEXT_DIST_DIR=".next"
    node "$NEXT_CLI" start
    ;;
esac
