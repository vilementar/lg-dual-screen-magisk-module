#!/usr/bin/env bash
# Skrypt budujacy kernel LineageOS 23.2 dla LG Velvet 5G (caymanlm)
# z patchem cold-boot Dual Screen (-ENODEV) + KernelSU-Next (dla 4.19 non-GKI)
# oraz przepakowujacy oryginalny boot.img uzytkownika.
set -euo pipefail

WORKDIR="${WORKDIR:-$PWD/kernel_build}"
PROJ_DIR="$(cd "$(dirname "$0")/.." && pwd)"
KERNEL_BRANCH="${KERNEL_BRANCH:-lineage-23.2}"
BOOT_IMG="${BOOT_IMG:-$PROJ_DIR/lineage_boot/boot.img}"
CONFIG_SRC="${CONFIG_SRC:-$PROJ_DIR/lineage_boot/unpacked/lineage_kernel.config}"
PATCH_FILE="$PROJ_DIR/kernel_patch/caymanlm_0001-lge_ds3-retry-ds_dp_config-on-ENODEV.patch"
OUT_BOOT="$PROJ_DIR/dist/boot_caymanlm_ds_ksu.img"

mkdir -p "$WORKDIR" "$PROJ_DIR/dist"
cd "$WORKDIR"

echo "[1/6] Instalacja narzedzi budowania (jesli brakuje)..."
if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y git bc bison flex libssl-dev libelf-dev python3 cpio lz4 zstd curl unzip pahole build-essential gcc-aarch64-linux-gnu binutils-aarch64-linux-gnu gcc-arm-linux-gnueabi
fi

echo "[2/6] Pobieranie LineageOS/android_kernel_lge_sm7250 ($KERNEL_BRANCH)..."
if [ ! -d kernel_sm7250 ]; then
  git clone --depth=1 -b "$KERNEL_BRANCH" https://github.com/LineageOS/android_kernel_lge_sm7250.git kernel_sm7250
fi
cd kernel_sm7250

echo "[3/6] Nakladanie patcha Dual Screen (-ENODEV cold-boot fix)..."
if ! grep -q "DS_DP_CONFIG_RETRY_MS" drivers/usb/misc/lge_ds3.c; then
  git apply "$PATCH_FILE"
fi

echo "[4/6] Integracja KernelSU-Next (branch legacy dla non-GKI 4.19)..."
if [ ! -d KernelSU-Next ]; then
  curl -LSs "https://raw.githubusercontent.com/KernelSU-Next/KernelSU-Next/legacy/kernel/setup.sh" | bash -s legacy
fi

echo "[5/6] Pobieranie oficjalnego kompilatora LineageOS Clang (r416183b)..."
CLANG_DIR="$WORKDIR/clang-r416183b"
if [ ! -d "$CLANG_DIR" ]; then
  git clone --depth=1 https://github.com/LineageOS/android_prebuilts_clang_kernel_linux-x86_clang-r416183b.git "$CLANG_DIR"
fi
export PATH="$CLANG_DIR/bin:$PATH"

mkdir -p out
make O=out ARCH=arm64 LLVM=1 LLVM_IAS=1 vendor/lineageos_cayman_defconfig

# Wlacz KSU + KPROBES + OVERLAY_FS + upewnij sie co do flag DS w konfiguracji
./scripts/config --file out/.config \
  -e KSU \
  -e KPROBES \
  -e HAVE_KPROBES \
  -e KPROBE_EVENTS \
  -e OVERLAY_FS \
  -e LGE_DUAL_SCREEN \
  -e LGE_USB_DS_DIRECT_SVID \
  -e LGE_USB_LATTICE_SLS11HC \
  -e FPGA_MGR_ICE40_SPI

make O=out ARCH=arm64 LLVM=1 LLVM_IAS=1 olddefconfig
make -j"$(nproc)" O=out \
  ARCH=arm64 \
  CC=clang \
  CLANG_TRIPLE=aarch64-linux-gnu- \
  CROSS_COMPILE=aarch64-linux-gnu- \
  CROSS_COMPILE_ARM32=arm-linux-gnueabi- \
  LLVM=1 \
  LLVM_IAS=1 \
  Image

echo "[6/6] Przepakowanie boot.img za pomoca magiskboot..."
TOOLS_DIR="$WORKDIR/tools"
mkdir -p "$TOOLS_DIR"
if [ ! -x "$TOOLS_DIR/magiskboot" ]; then
  curl -L -o "$TOOLS_DIR/magisk.apk" "https://github.com/topjohnwu/Magisk/releases/download/v28.1/Magisk-v28.1.apk"
  unzip -j "$TOOLS_DIR/magisk.apk" "lib/x86_64/libmagiskboot.so" -d "$TOOLS_DIR"
  mv "$TOOLS_DIR/libmagiskboot.so" "$TOOLS_DIR/magiskboot"
  chmod +x "$TOOLS_DIR/magiskboot"
fi

REPACK_DIR="$WORKDIR/repack"
rm -rf "$REPACK_DIR"
mkdir -p "$REPACK_DIR"
cd "$REPACK_DIR"
cp "$BOOT_IMG" boot.img
"$TOOLS_DIR/magiskboot" unpack boot.img
cp "$WORKDIR/kernel_sm7250/out/arch/arm64/boot/Image" kernel
"$TOOLS_DIR/magiskboot" repack boot.img "$OUT_BOOT"
echo "GOTOWE! Wygenerowano: $OUT_BOOT"
