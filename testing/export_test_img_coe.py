import os
import cv2
import numpy as np

def image_to_coe(img_path, out_coe):
    img = cv2.imread(img_path, cv2.IMREAD_GRAYSCALE)
    if img is None:
        raise FileNotFoundError(f"Cannot read {img_path}")
    assert img.shape == (128, 128), f"Expected 128x128, got {img.shape}"

    # Exact scaling contract from golden_model_coe.py
    img_int8 = np.round((img / 255.0) * 127.0).astype(np.int8)
    flat = img_int8.flatten()

    os.makedirs(os.path.dirname(out_coe), exist_ok=True)
    with open(out_coe, 'w') as f:
        f.write("memory_initialization_radix=16;\nmemory_initialization_vector=\n")
        for i, val in enumerate(flat):
            term = ";" if i == len(flat) - 1 else ",\n"
            f.write(f"{int(val) & 0xFF:02X}{term}")
    print(f"Exported {out_coe} ({len(flat)} pixels, min={flat.min()}, max={flat.max()})")

if __name__ == "__main__":
    image_to_coe("dataset/clear/tile_0000.png", "output_coe_files/test_clear_img.coe")
    image_to_coe("dataset/cloudy/tile_0000.png", "output_coe_files/test_cloudy_img.coe")