#!/usr/bin/env bash
set -euo pipefail

# fallback to musl binary
install_musl_rgctl() {
  local arch
  local tag
  local version

  # Get architecture
  case "$(uname -m)" in
    x86_64 | amd64)
      arch="x86_64"
      ;;
    aarch64 | arm64)
      arch="aarch64"
      ;;
    *)
      echo "Unsupported rgctl architecture: $(uname -m)" >&2
      return 1
      ;;
  esac

  # Get Git tag of latest release
  tag="$(curl -fsSL -o /dev/null -w '%{url_effective}' https://github.com/rgctl/rgctl/releases/latest)"
  tag="${tag##*/}"
  version="${tag#v}"

  # Install musl binary
  curl -fsSL \
    "https://github.com/rgctl/rgctl/releases/download/${tag}/rgctl-${version}-${arch}-unknown-linux-musl.tar.gz" |
    tar -xzf - -C /usr/local/bin rgctl
}

# install using official installer
curl -fsSL https://rgctl.io/install.sh |
  RGCTL_INSTALL_DIR=/usr/local/bin sh

echo "rgctl version output:"
if ! rgctl --version; then
  echo "Falling back to the musl rgctl release"
  install_musl_rgctl
  rgctl --version
fi
