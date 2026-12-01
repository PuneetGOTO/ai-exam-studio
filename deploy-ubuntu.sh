#!/usr/bin/env bash
set -Eeuo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
archive="$root/AI-Exam-Studio-Ubuntu.zip"
source_dir="$root/.ai-exam-studio-source"
checksum='9cd5f794e9c4b719789eaac42cbc473196fda82a2c19c2a8b3f615086e359d21'

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  printf '%s\n' '用法：sudo bash deploy-ubuntu.sh --host <公网域名或公网 IPv4>'
  exit 0
fi
if [[ ! -f "$source_dir/deploy-ubuntu.sh" ]]; then
  [[ ! -e "$source_dir" && ! -L "$source_dir" ]] || {
    printf '发现不完整的项目目录 %s，请核对后再部署。\n' "$source_dir" >&2
    exit 1
  }
  [[ -f "$archive" ]] || {
    printf '找不到 %s，请先下载完整仓库。\n' "$archive" >&2
    exit 1
  }
  read -r actual _ < <(sha256sum "$archive")
  [[ "$actual" == "$checksum" ]] || {
    printf '%s\n' '源码包的 SHA-256 校验失败。' >&2
    exit 1
  }
  if ! command -v unzip >/dev/null && ! command -v python3 >/dev/null; then
    ((EUID == 0)) || { printf '%s\n' '请安装 unzip，或用 sudo 执行部署。' >&2; exit 1; }
    apt-get update
    apt-get install -y unzip
  fi
  temporary="$(mktemp -d "$root/.ai-exam-studio-extract.XXXXXXXX")"
  trap 'rm -rf -- "$temporary"' EXIT
  if command -v unzip >/dev/null; then
    unzip -q "$archive" -d "$temporary"
  else
    python3 -m zipfile -e "$archive" "$temporary"
  fi
  [[ -f "$temporary/ai-exam-studio/deploy-ubuntu.sh" && -f "$temporary/ai-exam-studio/backend/Dockerfile" ]]
  mv -T -- "$temporary/ai-exam-studio" "$source_dir"
  rmdir -- "$temporary"
  trap - EXIT
fi
exec bash "$source_dir/deploy-ubuntu.sh" "$@"
