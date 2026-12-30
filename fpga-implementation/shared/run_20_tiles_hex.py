import struct
import sys
import serial

PORT = sys.argv[1] if len(sys.argv) > 1 else "COM4"
BAUD = 115200
HEX_FILE = "tiles_20x16384.hex"
NUM_TILES = 20
TILE_BYTES = 16384

with open(HEX_FILE, "r") as f:
    raw_bytes = bytes(int(line.strip(), 16) for line in f if line.strip())

with serial.Serial(PORT, BAUD, timeout=5) as ser:
    for t in range(NUM_TILES):
        tile = raw_bytes[t * TILE_BYTES : (t + 1) * TILE_BYTES]
        ser.reset_input_buffer()
        ser.write(tile)
        ser.flush()

        rx = ser.read(9)
        if len(rx) != 9:
            print(f"Tile {t:2d} | ERROR: received {len(rx)} bytes")
            continue

        is_cloudy = rx[0]
        logit = struct.unpack(">i", rx[1:5])[0]
        cycles = struct.unpack(">I", rx[5:9])[0]
        label = "CLOUDY" if is_cloudy else " CLEAR"
        print(f"Tile {t:2d} | cycles={cycles} | logit={logit:10d} | cloudy={is_cloudy} ({label})")