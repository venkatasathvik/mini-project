import io
import os
import zipfile
import numpy as np
import cv2
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import TensorDataset, DataLoader

ZIP_PATH = r"C:\Users\sathv\OneDrive\Desktop\training data set\skypulse\FY-2H_NPY_9CH_Feb-May2026.zip".strip('"')
TILE_SIZE = 128
TEST_START_DATE = "20260421"
MAX_TRAIN_PER_CLASS = 1000
MAX_TEST_PER_CLASS = 500


def sym_int8_ste(w: torch.Tensor) -> torch.Tensor:
    max_val = torch.clamp(w.detach().abs().max(), min=1e-8)
    scale = max_val / 127.0
    w_q = torch.clamp(torch.round(w / scale), -127.0, 127.0) * scale
    return w + (w_q - w).detach()


def quantize_int8(w: torch.Tensor) -> np.ndarray:
    w_np = w.detach().cpu().numpy()
    max_val = max(float(np.max(np.abs(w_np))), 1e-8)
    scale = 127.0 / max_val
    return np.clip(np.round(w_np * scale), -127, 127).astype(np.int8)


class MicroCNN(nn.Module):
    def __init__(self, in_ch: int, qat: bool = True):
        super().__init__()
        self.qat = qat
        self.conv1_w = nn.Parameter(torch.empty(4, in_ch, 3, 3))
        nn.init.kaiming_normal_(self.conv1_w, nonlinearity="relu")
        self.fc_w = nn.Parameter(torch.empty(1, 16384))
        nn.init.xavier_uniform_(self.fc_w)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        cw = sym_int8_ste(self.conv1_w) if self.qat else self.conv1_w
        fw = sym_int8_ste(self.fc_w) if self.qat else self.fc_w
        h = F.relu(F.conv2d(x, cw, bias=None, stride=1, padding=1))
        h = F.max_pool2d(h, kernel_size=2, stride=2)
        return F.linear(h.flatten(1), fw, bias=None).squeeze(-1)


def exact_int8_logits(x_i8: np.ndarray, conv_i8: np.ndarray, fc_i8: np.ndarray) -> np.ndarray:
    n, c_in, h, w = x_i8.shape
    pad = np.pad(x_i8.astype(np.int32), ((0, 0), (0, 0), (1, 1), (1, 1)), mode="constant")
    acc = np.zeros((n, 4, h, w), dtype=np.int32)
    for f in range(4):
        for c in range(c_in):
            for ky in range(3):
                for kx in range(3):
                    acc[:, f] += pad[:, c, ky:ky + h, kx:kx + w] * int(conv_i8[f, c, ky, kx])
    pooled = np.maximum(acc, 0).reshape(n, 4, 64, 2, 64, 2).max(axis=(3, 5))
    flat = pooled.reshape(n, -1).astype(np.int64)
    return flat @ fc_i8.reshape(-1).astype(np.int64)


def collect_tiles_from_zip(mode: str, min_hour: int = 11, max_hour: int = 14, save_png_dir: str | None = None):
    """
    mode:
      - 'vis'     : ch 4 (vis), same rule as baseline script
      - 'ir1'     : ch 0 (ir1), cold/warm contrast on IR1 (adjust sign if inverted)
      - 'ir_diff' : ch 5 (split_window_ir1_minus_ir2, or ch 0 - ch 1)
      - 'ir1_ir2' : 2-channel [ch 0, ch 1]
    """
    if save_png_dir:
        os.makedirs(os.path.join(save_png_dir, "train", "clear"), exist_ok=True)
        os.makedirs(os.path.join(save_png_dir, "train", "cloudy"), exist_ok=True)
        os.makedirs(os.path.join(save_png_dir, "test", "clear"), exist_ok=True)
        os.makedirs(os.path.join(save_png_dir, "test", "cloudy"), exist_ok=True)

    with zipfile.ZipFile(ZIP_PATH, "r") as zf:
        train_m, test_m = [], []
        for m in sorted(zf.namelist()):
            if not m.lower().endswith(".npy"):
                continue
            stem = os.path.splitext(m.split("/")[-1])[0]
            try:
                d_str, t_str = stem.split("_")
                hr = int(t_str[:2])
                if min_hour <= hr <= max_hour:
                    (test_m if d_str >= TEST_START_DATE else train_m).append(m)
            except ValueError:
                continue

        train_sel = train_m[::max(1, len(train_m) // 250)]
        test_sel = test_m[::max(1, len(test_m) // 150)]

        def pull_split(members, cap_per_class, split_name):
            xs, ys = [], []
            c_cnt = cl_cnt = 0
            for mem in members:
                if c_cnt >= cap_per_class and cl_cnt >= cap_per_class:
                    break
                arr = np.load(io.BytesIO(zf.read(mem)))  # (589, 651, 9) float32
                vis = arr[:, :, 4]
                if vis.max() <= 0.01:
                    continue

                ir1 = arr[:, :, 0]
                ir2 = arr[:, :, 1]
                diff = arr[:, :, 5] if arr.shape[-1] > 5 else (ir1 - ir2)

                if mode == "vis":
                    feat = np.clip(vis, 0.0, 1.0)[None, ...]
                    score_grid = np.round(np.clip(vis, 0.0, 1.0) * 255.0)
                    is_cloudy_fn = lambda v: v > 110
                    is_clear_fn = lambda v: v < 70
                    valid_fn = lambda v: v >= 6
                elif mode == "ir1":
                    f0 = np.clip(ir1, 0.0, 1.0)
                    feat = f0[None, ...]
                    # Lower IR1 brightness = colder cloud top (check printed patch means first!)
                    score_grid = f0
                    is_cloudy_fn = lambda v: v < 0.35
                    is_clear_fn = lambda v: v > 0.55
                    valid_fn = lambda v: v > 0.01
                elif mode == "ir_diff":
                    f0 = np.clip((diff + 1.0) * 0.5, 0.0, 1.0)
                    feat = f0[None, ...]
                    score_grid = diff
                    is_cloudy_fn = lambda v: v < -0.05
                    is_clear_fn = lambda v: v > 0.05
                    valid_fn = lambda v: abs(v) > 1e-4
                elif mode == "ir1_ir2":
                    f0 = np.clip(ir1, 0.0, 1.0)
                    f1 = np.clip(ir2, 0.0, 1.0)
                    feat = np.stack([f0, f1], axis=0)
                    score_grid = f0
                    is_cloudy_fn = lambda v: v < 0.35
                    is_clear_fn = lambda v: v > 0.55
                    valid_fn = lambda v: v > 0.01
                else:
                    raise ValueError(mode)

                h, w = vis.shape
                for y in range(0, h - TILE_SIZE + 1, TILE_SIZE):
                    for x in range(0, w - TILE_SIZE + 1, TILE_SIZE):
                        if c_cnt >= cap_per_class and cl_cnt >= cap_per_class:
                            break
                        s_val = float(np.mean(score_grid[y:y + TILE_SIZE, x:x + TILE_SIZE]))
                        if not valid_fn(s_val):
                            continue

                        patch_i8 = np.round(feat[:, y:y + TILE_SIZE, x:x + TILE_SIZE] * 127.0).astype(np.int8)
                        if is_cloudy_fn(s_val) and c_cnt < cap_per_class:
                            xs.append(patch_i8)
                            ys.append(1)
                            if save_png_dir:
                                cv2.imwrite(
                                    os.path.join(save_png_dir, split_name, "cloudy", f"{mode}_{c_cnt:04d}.png"),
                                    np.round(feat[0, y:y + TILE_SIZE, x:x + TILE_SIZE] * 255.0).astype(np.uint8),
                                )
                            c_cnt += 1
                        elif is_clear_fn(s_val) and cl_cnt < cap_per_class:
                            xs.append(patch_i8)
                            ys.append(0)
                            if save_png_dir:
                                cv2.imwrite(
                                    os.path.join(save_png_dir, split_name, "clear", f"{mode}_{cl_cnt:04d}.png"),
                                    np.round(feat[0, y:y + TILE_SIZE, x:x + TILE_SIZE] * 255.0).astype(np.uint8),
                                )
                            cl_cnt += 1

            print(f"  [{mode} | {split_name}] clear={cl_cnt}, cloudy={c_cnt}")
            return np.array(xs, dtype=np.int8), np.array(ys, dtype=np.int64)

        x_tr, y_tr = pull_split(train_sel, MAX_TRAIN_PER_CLASS, "train")
        x_te, y_te = pull_split(test_sel, MAX_TEST_PER_CLASS, "test")
        return x_tr, y_tr, x_te, y_te


def run_exp(label: str, mode: str, qat: bool, epochs: int = 12):
    torch.manual_seed(42)
    np.random.seed(42)
    x_tr, y_tr, x_te, y_te = collect_tiles_from_zip(mode)
    if len(x_tr) == 0 or len(x_te) == 0:
        print(f"Skipping {label}: check threshold ranges on your frames.")
        return

    ds = TensorDataset(torch.from_numpy(x_tr.astype(np.float32)), torch.from_numpy(y_tr.astype(np.float32)))
    loader = DataLoader(ds, batch_size=16, shuffle=True)
    model = MicroCNN(in_ch=x_tr.shape[1], qat=qat)
    opt = torch.optim.Adam(model.parameters(), lr=5e-4)
    crit = nn.BCEWithLogitsLoss()

    model.train()
    for _ in range(epochs):
        for xb, yb in loader:
            opt.zero_grad()
            loss = crit(model(xb), yb)
            loss.backward()
            opt.step()

    model.eval()
    with torch.no_grad():
        fp_logits = model(torch.from_numpy(x_te.astype(np.float32))).numpy()
        fp_acc = float(np.mean((fp_logits > 0) == y_te) * 100.0)

    c_i8 = quantize_int8(model.conv1_w)
    f_i8 = quantize_int8(model.fc_w)
    hw_logits = exact_int8_logits(x_te, c_i8, f_i8)
    int8_acc = float(np.mean((hw_logits > 0) == y_te) * 100.0)
    print(f"--> {label:28s} | Unseen FP32: {fp_acc:5.2f}% | Unseen INT8: {int8_acc:5.2f}%\n")


if __name__ == "__main__":
    run_exp("1-Ch VIS (PTQ baseline)", "vis", qat=False)
    run_exp("1-Ch IR1 (QAT)", "ir1", qat=True)
    run_exp("1-Ch IR1-IR2 (QAT)", "ir_diff", qat=True)
    run_exp("2-Ch IR1+IR2 (QAT)", "ir1_ir2", qat=True)