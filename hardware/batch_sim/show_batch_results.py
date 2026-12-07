import os
import csv
import cv2
import numpy as np

OUT_DIR = os.path.dirname(__file__)

def main():
    manifest = {}
    with open(os.path.join(OUT_DIR, "batch_manifest.csv"), "r") as f:
        for row in csv.DictReader(f):
            manifest[int(row["tile_idx"])] = row

    results = []
    with open(os.path.join(OUT_DIR, "rtl_results.csv"), "r") as f:
        for row in csv.DictReader(f):
            results.append(row)

    cols = 5
    rows = (len(results) + cols - 1) // cols
    cell_w, cell_h = 220, 220
    pad = 14
    header_h = 78

    canvas_w = cols * cell_w + (cols + 1) * pad
    canvas_h = header_h + rows * cell_h + (rows + 1) * pad
    canvas = np.full((canvas_h, canvas_w, 3), (24, 26, 32), dtype=np.uint8)

    exact_cnt = sum(int(r["bit_exact"]) for r in results)
    acc_cnt   = sum(1 for r in results if int(r["rtl_is_cloudy"]) == int(r["gt_label"]))
    drop_cnt  = sum(int(r["rtl_is_cloudy"]) for r in results)
    tot_cyc   = sum(int(r["cycles"]) for r in results)
    tot_ms    = tot_cyc / 90000.0

    title = f"OpenPulse Vivado RTL Batch Screening ({len(results)} Unseen FY-2H Tiles @ 90 MHz)"
    sub   = (f"RTL vs Python: {exact_cnt}/{len(results)} BIT-EXACT  |  "
             f"Correct: {acc_cnt}/{len(results)}  |  "
             f"Downlink Saved: {drop_cnt}/{len(results)} Dropped  |  "
             f"Total Latency: {tot_ms:.2f} ms")
    cv2.putText(canvas, title, (pad, 32), cv2.FONT_HERSHEY_SIMPLEX, 0.72, (245, 245, 245), 2, cv2.LINE_AA)
    cv2.putText(canvas, sub,   (pad, 60), cv2.FONT_HERSHEY_SIMPLEX, 0.50, (120, 220, 255), 1, cv2.LINE_AA)

    for idx, r in enumerate(results):
        t_idx = int(r["tile_idx"])
        rtl_cloudy = int(r["rtl_is_cloudy"])
        gt_cloudy  = int(r["gt_label"])
        rtl_logit  = int(r["rtl_logit"])
        m = manifest[t_idx]

        img = cv2.imread(m["img_path"], cv2.IMREAD_GRAYSCALE)
        img = cv2.resize(img, (150, 150), interpolation=cv2.INTER_NEAREST)
        img_bgr = cv2.cvtColor(img, cv2.COLOR_GRAY2BGR)

        # Green = CLEAR (KEEP), Red = CLOUDY (DROP)
        color = (60, 60, 235) if rtl_cloudy == 1 else (70, 200, 80)
        tag   = "CLOUDY -> DROP" if rtl_cloudy == 1 else "CLEAR -> KEEP"
        gt_s  = "CLOUDY" if gt_cloudy == 1 else "CLEAR"

        r_pos = idx // cols
        c_pos = idx % cols
        x0 = pad + c_pos * (cell_w + pad)
        y0 = header_h + pad + r_pos * (cell_h + pad)

        cv2.rectangle(canvas, (x0, y0), (x0 + cell_w, y0 + cell_h), (38, 42, 52), -1)
        cv2.rectangle(canvas, (x0, y0), (x0 + cell_w, y0 + cell_h), color, 2)

        ix = x0 + (cell_w - 150) // 2
        iy = y0 + 10
        canvas[iy:iy+150, ix:ix+150] = img_bgr

        cv2.putText(canvas, f"#{t_idx:02d} {tag}", (x0 + 10, y0 + 180),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.48, color, 2, cv2.LINE_AA)
        cv2.putText(canvas, f"RTL: {rtl_logit} | GT:{gt_s}", (x0 + 10, y0 + 204),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.39, (220, 220, 220), 1, cv2.LINE_AA)

    out_png = os.path.join(OUT_DIR, "batch_screening_result.png")
    cv2.imwrite(out_png, canvas)
    print(f"\nSaved visual RTL screening board -> {out_png}")
    os.startfile(out_png)

if __name__ == "__main__":
    main()