import os
import numpy as np
import torch
import torch.nn as nn
import torch.optim as optim
import torchvision.transforms as transforms
from torchvision.datasets import ImageFolder
from torch.utils.data import DataLoader

torch.manual_seed(42)
np.random.seed(42)

TRAIN_DIR = "dataset_fy2h_train"
TEST_DIR = "test_dataset_of_skypulse"
OUT_DIR = "output_coe_files"


class VisMicroCNN(nn.Module):
    def __init__(self):
        super().__init__()
        self.conv1 = nn.Conv2d(1, 4, kernel_size=3, padding=1, bias=False)
        self.relu = nn.ReLU()
        self.pool = nn.MaxPool2d(kernel_size=2, stride=2)
        self.fc = nn.Linear(16384, 1, bias=False)

    def forward(self, x):
        x = self.pool(self.relu(self.conv1(x)))
        return self.fc(torch.flatten(x, 1))


def quantize_sym_int8(tensor_fp32: torch.Tensor) -> np.ndarray:
    arr = tensor_fp32.detach().cpu().numpy()
    max_abs = float(np.max(np.abs(arr)))
    if max_abs == 0.0:
        return np.zeros_like(arr, dtype=np.int8)
    scale = 127.0 / max_abs
    return np.clip(np.round(arr * scale), -128, 127).astype(np.int8)


def write_coe(values_i8: np.ndarray, path: str):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    flat = values_i8.flatten()
    with open(path, "w") as f:
        f.write("memory_initialization_radix=16;\nmemory_initialization_vector=\n")
        for i, v in enumerate(flat):
            term = ";" if i == len(flat) - 1 else ",\n"
            f.write(f"{int(v) & 0xFF:02X}{term}")
    print(f"Wrote {path} ({len(flat)} values)")


def exact_hw_logit(tile_i8: np.ndarray, conv_i8: np.ndarray, fc_i8: np.ndarray) -> int:
    # tile_i8: (128, 128) int8 in [0, 127], conv_i8: (4, 1, 3, 3), fc_i8: (1, 16384)
    pad = np.pad(tile_i8.astype(np.int32), ((1, 1), (1, 1)), mode="constant")
    conv_out = np.zeros((4, 128, 128), dtype=np.int32)
    for f in range(4):
        for ky in range(3):
            for kx in range(3):
                conv_out[f] += pad[ky:ky + 128, kx:kx + 128] * int(conv_i8[f, 0, ky, kx])
    pooled = np.maximum(conv_out, 0).reshape(4, 64, 2, 64, 2).max(axis=(2, 4))
    return int(np.dot(pooled.flatten().astype(np.int64), fc_i8.flatten().astype(np.int64)))


def main():
    tfm = transforms.Compose([
        transforms.Grayscale(num_output_channels=1),
        transforms.Resize((128, 128)),
        transforms.ToTensor(),
        transforms.Lambda(lambda x: x * 127.0),
    ])

    train_ds = ImageFolder(TRAIN_DIR, transform=tfm)
    test_ds = ImageFolder(TEST_DIR, transform=tfm)
    train_loader = DataLoader(train_ds, batch_size=16, shuffle=True)

    model = VisMicroCNN()
    crit = nn.BCEWithLogitsLoss()
    opt = optim.Adam(model.parameters(), lr=5e-4)

    model.train()
    for ep in range(10):
        total_loss = 0.0
        for x, y in train_loader:
            opt.zero_grad()
            loss = crit(model(x), y.unsqueeze(1).float())
            loss.backward()
            opt.step()
            total_loss += loss.item()
        print(f"Epoch {ep+1:02d}/10 | Loss: {total_loss/len(train_loader):.4f}")

    conv_i8 = quantize_sym_int8(model.conv1.weight)
    fc_i8 = quantize_sym_int8(model.fc.weight)

    write_coe(conv_i8, os.path.join(OUT_DIR, "conv1_weights.coe"))
    write_coe(fc_i8, os.path.join(OUT_DIR, "fc_weights.coe"))

    correct = 0
    print("\nFirst 6 unseen VIS test tiles (exact INT8 hardware logits):")
    for idx in range(len(test_ds)):
        img_t, label = test_ds[idx]
        tile_i8 = np.round(img_t.squeeze(0).numpy()).astype(np.int8)
        logit = exact_hw_logit(tile_i8, conv_i8, fc_i8)
        pred = 1 if logit > 0 else 0
        if pred == label:
            correct += 1
        if idx < 6:
            print(f"  Tile #{idx:02d} | GT={label} | RTL_Logit={logit} | Pred={pred}")

    print(f"\nUnseen VIS INT8 Accuracy: {correct}/{len(test_ds)} ({correct/len(test_ds)*100:.2f}%)")


if __name__ == "__main__":
    main()