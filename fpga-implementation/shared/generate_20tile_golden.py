import csv
import glob
import os
import cv2
import numpy as np


def collect_20_images(base_dir: str) -> list[str]:
    roots = [
        os.path.join(base_dir, "test_dataset_of_skypulse"),
        os.path.join(base_dir, "dataset"),
        os.path.join(base_dir, "dataset_fy2h_train"),
        os.path.join(base_dir, "initial dataset"),
    ]
    found: list[str] = []
    exts = {".png", ".jpg", ".jpeg", ".tif", ".tiff"}
    for root in roots:
        if not os.path.isdir(root):
            continue
        for p in sorted(glob.glob(os.path.join(root, "**", "*.*"), recursive=True)):
            if os.path.isfile(p) and os.path.splitext(p)[1].lower() in exts:
                found.append(p)
                if len(found) == 20:
                    return found
    if not found:
        raise FileNotFoundError("No image files found in project image folders.")
    while len(found) < 20:
        found.append(found[len(found) % len(found)])
    return found[:20]


def main() -> None:
    base_dir = os.path.dirname(os.path.abspath(__file__))
    images = collect_20_images(base_dir)

    tiles = np.zeros((20, 16384), dtype=np.uint8)
    csv_path = os.path.join(base_dir, "golden_20tiles_template.csv")
    mem_path = os.path.join(base_dir, "tiles_20x16384.hex")

    with open(csv_path, "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["tile_idx", "image_path", "expected_cycles", "expected_logit32", "expected_is_cloudy"])
        for idx, path in enumerate(images):
            gray = cv2.imread(path, cv2.IMREAD_GRAYSCALE)
            if gray is None:
                raise RuntimeError(f"Failed to read {path}")
            resized = cv2.resize(gray, (128, 128))
            q_tile = np.round((resized.astype(np.float32) / 255.0) * 127.0).astype(np.uint8)
            tiles[idx] = q_tile.reshape(-1)
            # Fill expected_logit32 & expected_is_cloudy from your Python reference model
            writer.writerow([idx, path, 52264, "", ""])

    with open(mem_path, "w", encoding="utf-8") as mf:
        for idx in range(20):
            for b in tiles[idx]:
                mf.write(f"{int(b):02x}\n")

    print(f"Prepared 20 tiles -> {mem_path}")
    print(f"Created template  -> {csv_path}")


if __name__ == "__main__":
    main()