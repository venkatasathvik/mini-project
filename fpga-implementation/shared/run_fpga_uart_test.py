import glob
import os
import struct
import sys
import cv2
import numpy as np
import serial


def find_default_image(base_dir: str) -> str:
    search_root = os.path.join(base_dir, "test_dataset_of_skypulse")
    candidates = [
        p for p in glob.glob(os.path.join(search_root, "**", "*.*"), recursive=True)
        if os.path.isfile(p) and os.path.splitext(p)[1].lower() in {".png", ".jpg", ".jpeg", ".tif", ".tiff"}
    ]
    if not candidates:
        raise FileNotFoundError(f"No image files found under {search_root}")
    return sorted(candidates)[0]


def main() -> None:
    base_dir = os.path.dirname(os.path.abspath(__file__))
    port = sys.argv[1] if len(sys.argv) > 1 else "COM4"
    img_path = sys.argv[2] if len(sys.argv) > 2 else find_default_image(base_dir)

    img = cv2.imread(img_path, cv2.IMREAD_GRAYSCALE)
    if img is None:
        raise FileNotFoundError(f"Could not read image: {img_path}")

    resized = cv2.resize(img, (128, 128))
    payload = np.round((resized.astype(np.float32) / 255.0) * 127.0).astype(np.uint8).tobytes()

    with serial.Serial(port, 115200, timeout=5) as ser:
        ser.reset_input_buffer()
        tx_count = ser.write(payload)
        ser.flush()
        resp = ser.read(9)

    print(f"Image : {img_path}")
    print(f"TX    : {tx_count} bytes on {port} @ 115200 baud")
    print(f"RX    : {len(resp)} bytes ({resp.hex()})")

    if len(resp) != 9:
        raise RuntimeError(f"Expected 9 bytes back from {port}, got {len(resp)}")

    is_cloudy = resp[0]
    logit = struct.unpack(">i", resp[1:5])[0]
    cycles = struct.unpack(">I", resp[5:9])[0]
    print(f"Result: is_cloudy={is_cloudy}, logit={logit}, cycles={cycles}")


if __name__ == "__main__":
    main()