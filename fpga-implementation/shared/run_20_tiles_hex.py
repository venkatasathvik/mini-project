import subprocess
import sys
import numpy as np
from PIL import Image

PORT = sys.argv[1] if len(sys.argv) > 1 else "COM3"
HEX_FILE = "tiles_20x16384.hex"
NUM_TILES = 20
TILE_BYTES = 16384  # 128 x 128

with open(HEX_FILE, "r") as f:
    raw_bytes = [int(line.strip(), 16) for line in f if line.strip()]

assert len(raw_bytes) >= NUM_TILES * TILE_BYTES, "Hex file has fewer than 20 tiles."

for t in range(NUM_TILES):
    tile = np.array(raw_bytes[t * TILE_BYTES : (t + 1) * TILE_BYTES], dtype=np.uint8).reshape((128, 128))
    tmp_img = f"tmp_tile_{t:02d}.png"
    Image.fromarray(tile, mode="L").save(tmp_img)

    print(f"\n--- Tile {t} ---")
    subprocess.run([sys.executable, "run_fpga_uart_test.py", PORT, tmp_img], check=False)