#!/bin/sh
# Kept so older links keep working. Runs the installer that each release ships:
#
#   curl --proto '=https' --tlsv1.2 -LsSf https://github.com/casoon/opi/releases/latest/download/opi-installer.sh | sh
#
# OPI_VERSION pins a release, e.g. 0.15.3 or v0.15.3 (default: latest).
# OPI_INSTALL_DIR installs into another directory without touching PATH.
set -eu
version="${OPI_VERSION:-latest}"
if [ "$version" = "latest" ]; then
  url="https://github.com/casoon/opi/releases/latest/download/opi-installer.sh"
else
  url="https://github.com/casoon/opi/releases/download/v${version#v}/opi-installer.sh"
fi
if [ -n "${OPI_INSTALL_DIR:-}" ]; then
  OPI_UNMANAGED_INSTALL="$OPI_INSTALL_DIR"
  export OPI_UNMANAGED_INSTALL
fi
curl --proto '=https' --tlsv1.2 -LsSf "$url" | sh
