#!/usr/bin/env bash
set -euo pipefail

KERNEL_DIR="${1:-}"
KSU_REF="${2:-next}"

if [[ -z "$KERNEL_DIR" || ! -d "$KERNEL_DIR" ]]; then
  echo "Usage: $0 <kernel-dir> [kernelsu-next-ref]"
  exit 1
fi

KERNEL_DIR="$(cd "$KERNEL_DIR" && pwd)"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

echo "[KaellSU] Mengambil KernelSU-Next ($KSU_REF)..."
git clone --depth=1 --branch "$KSU_REF" \
  https://github.com/KernelSU-Next/KernelSU-Next.git "$WORK_DIR/KernelSU-Next"

if [[ ! -d "$WORK_DIR/KernelSU-Next/kernel" ]]; then
  echo "[KaellSU] Folder kernel upstream tidak ditemukan."
  exit 1
fi

mkdir -p "$KERNEL_DIR/drivers/kernelsu"
cp -a "$WORK_DIR/KernelSU-Next/kernel/." "$KERNEL_DIR/drivers/kernelsu/"

if ! grep -q 'drivers/kernelsu/Kconfig' "$KERNEL_DIR/drivers/Kconfig"; then
  printf '\nsource "drivers/kernelsu/Kconfig"\n' >> "$KERNEL_DIR/drivers/Kconfig"
fi

if ! grep -q 'kernelsu/' "$KERNEL_DIR/drivers/Makefile"; then
  printf '\nobj-$(CONFIG_KSU) += kernelsu/\n' >> "$KERNEL_DIR/drivers/Makefile"
fi

echo "[KaellSU] Driver disalin. Tambahkan CONFIG_KSU=y ke defconfig perangkat."
echo "[KaellSU] Selesai."
