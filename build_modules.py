import os
import re
import shutil
import tarfile
import zipfile
from pathlib import Path

BASE = Path(r"C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu")
TAR_PATH = BASE / "extracted" / "lg_velvet_blobs.tar.gz"
UNPACK_DIR = BASE / "extracted" / "rootfs"
DS_MOD = BASE / "lg_velvet_dualscreen_ksu"
EX_MOD = BASE / "lg_velvet_exclusives_ksu"
OUT_DIR = BASE / "dist"


def unpack_tar():
    if not TAR_PATH.exists() or TAR_PATH.stat().st_size < 10_000_000:
        raise RuntimeError(f"Archive missing or incomplete: {TAR_PATH}")
    if UNPACK_DIR.exists():
        shutil.rmtree(UNPACK_DIR)
    UNPACK_DIR.mkdir(parents=True, exist_ok=True)
    with tarfile.open(TAR_PATH, "r:gz") as tf:
        tf.extractall(UNPACK_DIR)
    print(f"Unpacked tar.gz to {UNPACK_DIR}")


def copy_rel(rel_src: str, mod_root: Path, rel_dst: str | None = None):
    src = UNPACK_DIR / rel_src
    if not src.exists():
        print(f"[SKIP missing] {rel_src}")
        return False
    dst = mod_root / (rel_dst if rel_dst else rel_src)
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
    return True


def build_vintf_fragment():
    manifest_src = UNPACK_DIR / "vendor/etc/vintf/manifest.xml"
    if not manifest_src.exists():
        print("[WARN] vendor/etc/vintf/manifest.xml missing")
        return
    text = manifest_src.read_text(encoding="utf-8", errors="ignore")
    wanted = {
        "vendor.lge.hardware.accessory",
        "vendor.lge.hardware.accessory.uevent",
        "vendor.lge.hardware.coverdisplay",
        "vendor.lge.hardware.display.brightness",
        "vendor.lge.hardware.display.uevent",
        "vendor.lge.hardware.dualscreen",
        "vendor.lge.hardware.lpwg",
        "vendor.lge.hardware.touch",
        "vendor.lge.hardware.usb",
        "vendor.lge.hardware.usb.uevent",
    }
    hal_blocks = re.findall(r"<hal\b[^>]*>.*?</hal>", text, flags=re.DOTALL)
    selected = []
    for blk in hal_blocks:
        m = re.search(r"<name>\s*([^<\s]+)\s*</name>", blk)
        if m and m.group(1) in wanted:
            selected.append("    " + blk.strip())
    fragment = '<manifest version="1.0" type="device">\n' + "\n".join(selected) + "\n</manifest>\n"
    out_xml = DS_MOD / "system/vendor/etc/vintf/manifest/lge_dualscreen.xml"
    out_xml.parent.mkdir(parents=True, exist_ok=True)
    out_xml.write_text(fragment, encoding="utf-8")
    print(f"Wrote VINTF fragment with {len(selected)} HAL entries: {out_xml}")


def populate_dualscreen():
    # Clean old system/optional dirs inside module
    for sub in ["system", "optional_ds_apks"]:
        p = DS_MOD / sub
        if p.exists():
            shutil.rmtree(p)

    # Vendor HAL binaries, init .rc, and .so libs
    ds_prefixes = (
        "vendor.lge.hardware.dualscreen",
        "vendor.lge.hardware.coverdisplay",
        "vendor.lge.hardware.accessory",
        "vendor.lge.hardware.lpwg",
        "vendor.lge.hardware.display.brightness",
        "vendor.lge.hardware.display.uevent",
        "vendor.lge.hardware.touch",
        "vendor.lge.hardware.usb",
    )

    for root, _, files in os.walk(UNPACK_DIR / "vendor"):
        rel_dir = Path(root).relative_to(UNPACK_DIR)
        for fn in files:
            if fn.startswith(ds_prefixes):
                copy_rel(str(rel_dir / fn), DS_MOD, str(Path("system") / rel_dir / fn))

    # system_ext native libs & HIDL java jars
    for sub in ["system/system_ext/lib", "system/system_ext/lib64", "system/system_ext/framework"]:
        src_dir = UNPACK_DIR / sub
        if src_dir.exists():
            for fn in os.listdir(src_dir):
                if fn.startswith(("vendor.lge.hardware.dualscreen", "vendor.lge.hardware.coverdisplay", "vendor.lge.hardware.accessory")):
                    copy_rel(f"{sub}/{fn}", DS_MOD, f"{sub}/{fn}")

    # Optional DS APKs (require platform signature or patched PackageManager, kept out of active overlay)
    opt_apks = [
        ("system/system_ext/app/DualScreenFirmware/DualScreenFirmware.apk", "optional_ds_apks/DualScreenFirmware.apk"),
        ("system/system_ext/priv-app/CoverDisplayTools/CoverDisplayTools.apk", "optional_ds_apks/CoverDisplayTools.apk"),
        ("product/priv-app/CoverDisplayHome/CoverDisplayHome.apk", "optional_ds_apks/CoverDisplayHome.apk"),
        ("product/priv-app/LGDSManager/LGDSManager.apk", "optional_ds_apks/LGDSManager.apk"),
        ("product/priv-app/GamePad/GamePad.apk", "optional_ds_apks/GamePad.apk"),
    ]
    for src, dst in opt_apks:
        copy_rel(src, DS_MOD, dst)

    build_vintf_fragment()


def populate_exclusives():
    for sub in ["system", "reference", "optional_system_signed_apks"]:
        p = EX_MOD / sub
        if p.exists():
            shutil.rmtree(p)

    # 1. Audio / LG 3D Sound libs & configs
    for arch in ["lib", "lib64"]:
        copy_rel(f"vendor/{arch}/libaise_core.so", EX_MOD, f"system/vendor/{arch}/libaise_core.so")
        for fx in ["libaisound.so", "liblgeffectwrapper.so", "libasphere.so", "libshoebox.so"]:
            copy_rel(f"vendor/{arch}/soundfx/{fx}", EX_MOD, f"system/vendor/{arch}/soundfx/{fx}")

    copy_rel("vendor/etc/aisound_tune.xml", EX_MOD, "system/vendor/etc/aisound_tune.xml")
    copy_rel("vendor/etc/streamsoundoptimizer_whitelistapps.xml", EX_MOD, "system/vendor/etc/streamsoundoptimizer_whitelistapps.xml")

    # Reference stock configs (do not blindly overwrite ROM's active XMLs)
    for ref in ["vendor/etc/audio_effects.xml", "vendor/etc/audio_effects.conf", "vendor/etc/mixer_paths.xml"]:
        copy_rel(ref, EX_MOD, f"reference/{Path(ref).name}")

    # 2. Camera vendor blobs
    for arch in ["lib", "lib64"]:
        cam_dir = UNPACK_DIR / f"vendor/{arch}/camera/components"
        if cam_dir.exists():
            for fn in os.listdir(cam_dir):
                copy_rel(f"vendor/{arch}/camera/components/{fn}", EX_MOD, f"system/vendor/{arch}/camera/components/{fn}")
        for fn in ["lib.com.lge.elvis.so", "com.lge.feature2.swmf.so"]:
            copy_rel(f"vendor/{arch}/{fn}", EX_MOD, f"system/vendor/{arch}/{fn}")

    # 3. Shared frameworks & permissions
    copy_rel("system/framework/lge-res/lge-res.apk", EX_MOD, "system/framework/lge-res/lge-res.apk")
    for fw in ["audiosphere.jar", "com.lge.sui.jar", "com.lge.camerasolution.jar"]:
        copy_rel(f"system/system_ext/framework/{fw}", EX_MOD, f"system/system_ext/framework/{fw}")

    for perm in [
        "system/system_ext/etc/permissions/audiosphere.xml",
        "system/system_ext/etc/permissions/com.lge.sui.xml",
        "system/system_ext/etc/permissions/com.lge.camerasolution.xml",
        "system/system_ext/etc/permissions/com.lge.hifirecorder.xml",
        "system/system_ext/etc/permissions/com.lge.lgapps_permissions.xml",
        "system/system_ext/etc/permissions/privapp-permissions-lge-caymanlm-system_ext.xml",
        "product/etc/permissions/privapp-permissions-lge-caymanlm-product.xml",
        "system/etc/permissions/privapp-permissions-lge-caymanlm-system.xml",
    ]:
        dst = perm if perm.startswith("system/") else f"system/{perm}"
        copy_rel(perm, EX_MOD, dst)

    # 4. Standalone LG Exclusive APKs (no android.uid.system sharedUserId)
    standalone_apks = [
        ("system/system_ext/priv-app/LGEqualizerSetting/LGEqualizerSetting.apk", "system/system_ext/priv-app/LGEqualizerSetting/LGEqualizerSetting.apk"),
        ("system/system_ext/priv-app/LGHiFiRecorder/LGHiFiRecorder.apk", "system/system_ext/priv-app/LGHiFiRecorder/LGHiFiRecorder.apk"),
        ("system/system_ext/priv-app/LGMusicController/LGMusicController.apk", "system/system_ext/priv-app/LGMusicController/LGMusicController.apk"),
        ("system/system_ext/priv-app/LGMusicPicker/LGMusicPicker.apk", "system/system_ext/priv-app/LGMusicPicker/LGMusicPicker.apk"),
        ("product/app/LGMusic/LGMusic.apk", "system/product/app/LGMusic/LGMusic.apk"),
        ("product/app/GameLauncher/GameLauncher.apk", "system/product/app/GameLauncher/GameLauncher.apk"),
        ("product/priv-app/LGCameraApp/LGCameraApp.apk", "system/product/priv-app/LGCameraApp/LGCameraApp.apk"),
    ]
    for src, dst in standalone_apks:
        copy_rel(src, EX_MOD, dst)

    # 5. System-UID signed APKs kept in optional folder (need ROM platform signature / CorePatch)
    signed_apks = [
        ("product/priv-app/LGPenPrime/LGPenPrime.apk", "optional_system_signed_apks/LGPenPrime.apk"),
        ("product/priv-app/LGGameRecorder/LGGameRecorder.apk", "optional_system_signed_apks/LGGameRecorder.apk"),
        ("system/system_ext/priv-app/GameTools/GameTools.apk", "optional_system_signed_apks/GameTools.apk"),
        ("system/system_ext/priv-app/GameTuner/GameTuner.apk", "optional_system_signed_apks/GameTuner.apk"),
        ("system/system_ext/priv-app/LGCameraSolution/LGCameraSolution.apk", "optional_system_signed_apks/LGCameraSolution.apk"),
        ("system/system_ext/priv-app/com.lge.sui.widget/com.lge.sui.widget.apk", "optional_system_signed_apks/com.lge.sui.widget.apk"),
    ]
    for src, dst in signed_apks:
        copy_rel(src, EX_MOD, dst)


def zip_module(mod_dir: Path, out_zip: Path):
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(out_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for root, _, files in os.walk(mod_dir):
            for fn in sorted(files):
                fp = Path(root) / fn
                arc = fp.relative_to(mod_dir).as_posix()
                zf.write(fp, arc)
    size_mb = out_zip.stat().st_size / (1024 * 1024)
    print(f"Built {out_zip} ({size_mb:.2f} MB)")


if __name__ == "__main__":
    unpack_tar()
    populate_dualscreen()
    populate_exclusives()
    zip_module(DS_MOD, OUT_DIR / "lg_velvet_dualscreen_ksu.zip")
    zip_module(EX_MOD, OUT_DIR / "lg_velvet_exclusives_ksu.zip")
