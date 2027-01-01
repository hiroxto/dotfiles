#!/usr/bin/env zsh

set -eu

BIN_LOCAL_DIR="${HOME}/bin-local"

if [ ! -d "${BIN_LOCAL_DIR}" ]; then
    echo "Creating directory: ${BIN_LOCAL_DIR}"
    mkdir -p "${BIN_LOCAL_DIR}"
fi
