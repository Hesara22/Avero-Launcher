#!/usr/bin/env python3
"""
Process car renders from ChatGPT/DALL-E for use in Avero.

Usage:
    python3 tools/process_renders.py

What it does:
1. Reads PNGs/WEBPs from tools/raw_renders/
2. Removes black background (makes it transparent)
3. Crops to car bounds with padding
4. Resizes to standard dimensions (1800x700)
5. Saves processed images to assets/cars/base/
"""

import os
import sys

try:
    from PIL import Image, ImageFilter
except ImportError:
    print("Pillow not installed. Run: pip3 install Pillow")
    sys.exit(1)

RAW_DIR = os.path.join(os.path.dirname(__file__), "raw_renders")
BASE_OUTPUT_DIR = os.path.join(os.path.dirname(__file__), "..", "assets", "cars", "base")
LIGHTS_OUTPUT_DIR = os.path.join(os.path.dirname(__file__), "..", "assets", "cars", "lights")

TARGET_WIDTH = 1800
TARGET_HEIGHT = 700
BLACK_THRESHOLD = 30  # pixels darker than this are considered "black background"
PADDING = 40


def remove_black_background(img: Image.Image) -> Image.Image:
    """Replace black/near-black pixels with transparency."""
    img = img.convert("RGBA")
    pixels = img.load()
    width, height = img.size

    for y in range(height):
        for x in range(width):
            r, g, b, a = pixels[x, y]
            if r < BLACK_THRESHOLD and g < BLACK_THRESHOLD and b < BLACK_THRESHOLD:
                pixels[x, y] = (0, 0, 0, 0)

    return img


def crop_to_content(img: Image.Image, padding: int = PADDING) -> Image.Image:
    """Crop image to non-transparent content with padding."""
    bbox = img.getbbox()
    if bbox is None:
        return img

    left, top, right, bottom = bbox
    left = max(0, left - padding)
    top = max(0, top - padding)
    right = min(img.width, right + padding)
    bottom = min(img.height, bottom + padding)

    return img.crop((left, top, right, bottom))


def resize_to_standard(img: Image.Image, target_w: int = TARGET_WIDTH, target_h: int = TARGET_HEIGHT) -> Image.Image:
    """Resize image to fit within target dimensions, maintaining aspect ratio, centered on transparent canvas."""
    # Calculate scale to fit
    scale_w = target_w / img.width
    scale_h = target_h / img.height
    scale = min(scale_w, scale_h)

    new_w = int(img.width * scale)
    new_h = int(img.height * scale)

    resized = img.resize((new_w, new_h), Image.LANCZOS)

    # Center on transparent canvas
    canvas = Image.new("RGBA", (target_w, target_h), (0, 0, 0, 0))
    offset_x = (target_w - new_w) // 2
    offset_y = (target_h - new_h) // 2
    canvas.paste(resized, (offset_x, offset_y), resized)

    return canvas


def process_image(input_path: str, output_path: str):
    """Full processing pipeline for a single car render."""
    print(f"  Processing: {os.path.basename(input_path)}")

    img = Image.open(input_path)
    img = remove_black_background(img)
    img = crop_to_content(img)
    img = resize_to_standard(img)
    img.save(output_path, "PNG", optimize=True)

    file_size_kb = os.path.getsize(output_path) / 1024
    print(f"    -> {os.path.basename(output_path)} ({img.width}x{img.height}, {file_size_kb:.0f}KB)")


def main():
    # Create directories
    os.makedirs(RAW_DIR, exist_ok=True)
    os.makedirs(BASE_OUTPUT_DIR, exist_ok=True)
    os.makedirs(LIGHTS_OUTPUT_DIR, exist_ok=True)

    # Find raw renders
    raw_files = [
        f for f in os.listdir(RAW_DIR)
        if f.lower().endswith((".png", ".jpg", ".jpeg", ".webp"))
    ]

    if not raw_files:
        print(f"No images found in {RAW_DIR}/")
        print(f"Download car renders from ChatGPT and save them there.")
        print(f"\nExpected filenames:")
        expected = [
            "toyota_aqua_nhp10.png",
            "toyota_prius_xw30.png",
            "toyota_vitz_xp130.png",
            "toyota_corolla_axio_nke165.png",
            "suzuki_wagonr_mh55s.png",
            "suzuki_alto_ha36s.png",
            "suzuki_swift_zc33s.png",
            "honda_fit_gk.png",
            "honda_vezel_ru.png",
            "honda_grace_gm.png",
            "nissan_xtrail_t30_facelift.png",
            "nissan_march_k13.png",
            "perodua_axia.png",
            "mitsubishi_lancer_cs.png",
            "micro_panda.png",
        ]
        for name in expected:
            print(f"  - {name}")
        return

    print(f"Found {len(raw_files)} raw renders. Processing...\n")

    for filename in sorted(raw_files):
        input_path = os.path.join(RAW_DIR, filename)

        # Determine if this is a headlight overlay or base render
        base_name = os.path.splitext(filename)[0]
        if base_name.endswith("_lights") or base_name.endswith("_headlights"):
            # Headlight overlay
            output_name = base_name.replace("_headlights", "").replace("_lights", "") + ".png"
            output_path = os.path.join(LIGHTS_OUTPUT_DIR, output_name)
        else:
            # Base render
            output_path = os.path.join(BASE_OUTPUT_DIR, base_name + ".png")

        try:
            process_image(input_path, output_path)
        except Exception as e:
            print(f"  ERROR processing {filename}: {e}")

    print(f"\nDone! Check:")
    print(f"  Base renders: {BASE_OUTPUT_DIR}/")
    print(f"  Headlights:   {LIGHTS_OUTPUT_DIR}/")


if __name__ == "__main__":
    main()
