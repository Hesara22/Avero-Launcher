#!/usr/bin/env python3
"""
Download car renders from Car Image API for Avero.
"""

import os
import sys
import time
import urllib.request
import urllib.error
import json

API_KEY = "cimg_2FUDWIFcHWfE2jOWMupKjXaf81XQZg2D"
BASE_URL = "https://carimage.dev/api/v1/images/car"
OUTPUT_DIR = os.path.join(os.path.dirname(__file__), "raw_renders")

CARS = [
    {"make": "toyota", "model": "aqua", "year": "2014", "filename": "toyota_aqua_nhp10.png"},
    {"make": "toyota", "model": "prius", "year": "2012", "filename": "toyota_prius_xw30.png"},
    {"make": "toyota", "model": "vitz", "year": "2015", "filename": "toyota_vitz_xp130.png"},
    {"make": "toyota", "model": "corolla-axio", "year": "2015", "filename": "toyota_corolla_axio_nke165.png"},
    {"make": "suzuki", "model": "wagon-r", "year": "2020", "filename": "suzuki_wagonr_mh55s.png"},
    {"make": "suzuki", "model": "alto", "year": "2017", "filename": "suzuki_alto_ha36s.png"},
    {"make": "suzuki", "model": "swift", "year": "2020", "filename": "suzuki_swift_zc33s.png"},
    {"make": "honda", "model": "fit", "year": "2016", "filename": "honda_fit_gk.png"},
    {"make": "honda", "model": "vezel", "year": "2017", "filename": "honda_vezel_ru.png"},
    {"make": "honda", "model": "grace", "year": "2017", "filename": "honda_grace_gm.png"},
    {"make": "nissan", "model": "x-trail", "year": "2006", "filename": "nissan_xtrail_t30_facelift.png"},
    {"make": "nissan", "model": "march", "year": "2014", "filename": "nissan_march_k13.png"},
    {"make": "perodua", "model": "axia", "year": "2017", "filename": "perodua_axia.png"},
    {"make": "mitsubishi", "model": "lancer", "year": "2005", "filename": "mitsubishi_lancer_cs.png"},
    {"make": "geely", "model": "lc", "year": "2014", "filename": "micro_panda.png"},
]


def download_car(car, retry_count=0):
    params = f"make={car['make']}&model={car['model']}&year={car['year']}&view=side&color=white&width=1800"
    url = f"{BASE_URL}?{params}"

    req = urllib.request.Request(url)
    req.add_header("Authorization", f"Bearer {API_KEY}")

    output_path = os.path.join(OUTPUT_DIR, car["filename"])

    try:
        print(f"  Downloading: {car['make']} {car['model']} {car['year']}...")
        response = urllib.request.urlopen(req, timeout=30)
        status = response.getcode()

        if status == 200:
            content_type = response.headers.get("Content-Type", "")
            if "image" in content_type:
                with open(output_path, "wb") as f:
                    f.write(response.read())
                size_kb = os.path.getsize(output_path) / 1024
                print(f"    -> Saved {car['filename']} ({size_kb:.0f}KB)")
                return True
            else:
                # Might be JSON (queued)
                data = json.loads(response.read())
                print(f"    -> Queued: {data}")
                return False

    except urllib.error.HTTPError as e:
        body = e.read().decode("utf-8", errors="replace")
        if e.code == 409:
            # Image queued for generation
            try:
                data = json.loads(body)
                wait = data.get("estimatedWaitSeconds", 60)
            except Exception:
                wait = 60
            print(f"    -> Image queued, estimated wait: {wait}s")
            if retry_count < 3:
                print(f"    -> Waiting {min(wait, 120)}s then retrying...")
                time.sleep(min(wait, 120))
                return download_car(car, retry_count + 1)
            else:
                print(f"    -> Max retries reached, skipping")
                return False
        elif e.code == 404:
            print(f"    -> NOT FOUND (model may not exist in API catalog)")
            return False
        elif e.code == 401:
            print(f"    -> AUTH ERROR: Invalid API key")
            return False
        else:
            print(f"    -> HTTP {e.code}: {body[:200]}")
            return False
    except Exception as e:
        print(f"    -> Error: {e}")
        return False


def main():
    os.makedirs(OUTPUT_DIR, exist_ok=True)

    print(f"Downloading {len(CARS)} car renders from Car Image API...\n")

    success = 0
    failed = []

    for car in CARS:
        if download_car(car):
            success += 1
        else:
            failed.append(car)
        time.sleep(1)  # Rate limiting

    print(f"\n{'='*50}")
    print(f"Downloaded: {success}/{len(CARS)}")
    if failed:
        print(f"\nFailed ({len(failed)}):")
        for car in failed:
            print(f"  - {car['make']} {car['model']} {car['year']}")
        print(f"\nFor failed cars, try alternative names or generate via ChatGPT.")
    else:
        print("All cars downloaded successfully!")

    print(f"\nNext step: python3 tools/process_renders.py")


if __name__ == "__main__":
    main()
