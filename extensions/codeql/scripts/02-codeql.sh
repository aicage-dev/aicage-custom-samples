#!/usr/bin/env bash
set -euo pipefail

case "$(uname -m)" in
  x86_64)
    archive="codeql-bundle-linux64.tar.gz"
    ;;
  aarch64)
    archive="codeql-bundle-linux-arm64.tar.gz"
    ;;
  *)
    echo "Unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

tmp_dir="$(mktemp -d)"
trap 'rm -rf "${tmp_dir}"' EXIT

curl -fsSL \
  "https://github.com/github/codeql-action/releases/latest/download/${archive}" \
  -o "${tmp_dir}/${archive}"

rm -rf /opt/codeql
mkdir -p /opt/codeql
tar -xzf "${tmp_dir}/${archive}" --strip-components=1 -C /opt/codeql
ln -sfn /opt/codeql/codeql /usr/local/bin/codeql

echo "codeql version output:"
codeql version
