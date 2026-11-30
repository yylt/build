#!/bin/sh
# Install CNI plugin binaries only; never modify the host CNI configuration.
# Set SLEEP_LOOP=false for a one-shot install (e.g. an init container).
set -eu

CNI_BIN_DIR=${CNI_BIN_DIR:-/host/opt/cni/bin}
INSTALL_CNI=${INSTALL_CNI:-true}
SLEEP_LOOP=${SLEEP_LOOP:-true}

if [ "$INSTALL_CNI" = "true" ]; then
    if [ ! -d "$CNI_BIN_DIR" ]; then
        echo "ERR: CNI bin dir $CNI_BIN_DIR does not exist, mount the host /opt/cni/bin there" >&2
        exit 1
    fi
    echo "install CNI plugins to $CNI_BIN_DIR"
    for plugin in /plugins/*; do
        [ -f "$plugin" ] && [ -x "$plugin" ] || continue
        cp -f "$plugin" "$CNI_BIN_DIR/"
    done
fi

while [ "$SLEEP_LOOP" = "true" ]; do
    sleep 2147483647
done
