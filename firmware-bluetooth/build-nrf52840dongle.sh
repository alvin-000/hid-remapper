#!/bin/bash

# Builds only the Nordic nRF52840 Dongle (PCA10059) firmware (fork branch, not upstream).
#
# Reuses upstream's build.sh (SDK setup and the build function) without
# modifying it, so syncing this branch with upstream doesn't conflict:
# it takes a copy of build.sh, drops upstream's board list and adds ours.
#
#   docker run --rm -v $(pwd):/workdir/project -w /workdir/project/firmware-bluetooth #       ghcr.io/zephyrproject-rtos/ci:v0.29.2 ./build-nrf52840dongle.sh

set -e -u -o pipefail

cd "$(dirname "$0")"

script=$(mktemp ./.build-nrf52840dongle.XXXXXX.sh)
trap 'rm -f "$script"' EXIT

sed '/^build /d' build.sh > "$script"
echo 'build nrf52840dongle v3.4.2 nrf52840dongle/nrf52840' >> "$script"

bash "$script"
