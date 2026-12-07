import os
import csv
import glob
import cv2
import numpy as np

NUM_PER_CLASS = 10  # 10 Clear + 10 Cloudy = 20 tiles (change to 15 for 30 tiles)

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
COE_DIR  = os.path.join(BASE_DIR, "hardware", "coe_files")
TEST_DIR = os.path.join(BASE_DIR, "test_dataset_of_skypulse")
OUT_DIR  = os.path.dirname(__file__)

def parse_coe_hex(path):
    with open(path, "r") as f:
        text = f.read()
    vec = text.split("memory_initialization_vector=")[1]
    vec = vec.replace(";", " ").replace(",", " ")
    tokens = [t.strip() for t in vec.split() if t.strip()]
    u8 = np.array([int(t, 16) for t in tokens], dtype=np.uint8)
    i8 = u8.view(np.int8)
    return u8, i8

def quantize_img(img_path):
    img = cv2.imread(img_path, cv2.IMREAD_GRAYSCALE)
    if img.shape != (128, 128):
        img = cv2.resize(img, (128, 128), interpolation=cv2.INTER_AREA)
    u8 = np.round((img.astype(np.float32) / 255.0) * 127.0).astype(np.uint8)
    return u8, u8.view(np.int8)

def golden_infer_int8(img_i8, conv_w, fc_w):
    padded = np.pad(img_i8.astype(np.int32), 1, mode="constant", constant_values=0)
    conv_out = np.zeros((4, 128, 128), dtype=np.int32)
    for f in range(4):
        acc = np.zeros((128, 128), dtype=np.int32)
        for ky in range(3):
            for kx in range(3):
                acc += padded[ky:ky+128, kx:kx+128] * int(conv_w[f, ky, kx])
        conv_out[f] = acc
    relu = np.maximum(conv_out, 0)
    pooled = relu.reshape(4, 64, 2, 64, 2).max(axis=(2, 4))
    logit = int(np.sum(pooled.astype(np.int64).reshape(-1) * fc_w.astype(np.int64)))
    pred = 1 if logit > 0 else 0
    return logit, pred

def write_hex(path, arr_u8):
    with open(path, "w") as f:
        for val in arr_u8.reshape(-1):
            f.write(f"{int(val):02x}\n")

def main():
    conv_u8, conv_i8 = parse_coe_hex(os.path.join(COE_DIR, "conv1_weights.coe"))
    fc_u8, fc_i8     = parse_coe_hex(os.path.join(COE_DIR, "fc_weights.coe"))
    assert len(conv_i8) == 36 and len(fc_i8) == 16384, "Unexpected .coe weight count!"

    write_hex(os.path.join(OUT_DIR, "conv1_weights.hex"), conv_u8)
    write_hex(os.path.join(OUT_DIR, "fc_weights.hex"), fc_u8)

    conv_w = conv_i8.reshape(4, 3, 3)

    clear_files  = sorted(glob.glob(os.path.join(TEST_DIR, "clear", "*.png")))
    cloudy_files = sorted(glob.glob(os.path.join(TEST_DIR, "cloudy", "*.png")))

    # 1. Full 1,000-tile INT8 quantized accuracy verification
    c_ok = sum(golden_infer_int8(quantize_img(p)[1], conv_w, fc_i8)[1] == 0 for p in clear_files)
    k_ok = sum(golden_infer_int8(quantize_img(p)[1], conv_w, fc_i8)[1] == 1 for p in cloudy_files)
    tot  = len(clear_files) + len(cloudy_files)
    print(f"\n[Full Unseen INT8 Hardware-Weight Check] {c_ok + k_ok}/{tot} = {100*(c_ok+k_ok)/tot:.2f}%")
    print(f"  - Clear : {c_ok}/{len(clear_files)} ({100*c_ok/len(clear_files):.2f}%)")
    print(f"  - Cloudy: {k_ok}/{len(cloudy_files)} ({100*k_ok/len(cloudy_files):.2f}%)\n")

    # 2. Build interleaved 20-tile batch (Clear, Cloudy, Clear, Cloudy...)
    batch = []
    for i in range(NUM_PER_CLASS):
        batch.append((clear_files[i],  0))
        batch.append((cloudy_files[i], 1))

    all_pixels = []
    golden_lines = []
    manifest_rows = []

    for idx, (img_path, gt) in enumerate(batch):
        u8, i8 = quantize_img(img_path)
        logit, pred = golden_infer_int8(i8, conv_w, fc_i8)
        all_pixels.append(u8.reshape(-1))
        golden_lines.append(f"{logit} {gt}\n")
        manifest_rows.append([idx, img_path, os.path.basename(img_path), gt, logit, pred])

    write_hex(os.path.join(OUT_DIR, "batch_tiles.hex"), np.concatenate(all_pixels))
    with open(os.path.join(OUT_DIR, "golden_batch.txt"), "w") as f:
        f.writelines(golden_lines)

    with open(os.path.join(OUT_DIR, "batch_manifest.csv"), "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["tile_idx", "img_path", "filename", "gt_label", "golden_logit", "golden_pred"])
        w.writerows(manifest_rows)

    print(f"Exported {len(batch)} unseen tiles to hardware\\batch_sim\\batch_tiles.hex")
    print(f"  Tile 0 (Clear)  Golden Logit: {manifest_rows[0][4]}")
    print(f"  Tile 1 (Cloudy) Golden Logit: {manifest_rows[1][4]}")

if __name__ == "__main__":
    main()