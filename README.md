# 台灣影片 → 繁體中文字幕

在 Apple Silicon（M 系列）Mac 上，用 MLX 把本機影片或音訊轉成繁體中文 `.srt` 字幕，同時輸出 `.txt` 逐字稿與 `.json` 時間戳資料。

---

## 🚀 快速開始

```bash
# 1. 雙擊專案資料夾裡的這個檔案
啟動字幕工具.command

# 或在 Terminal 執行
cd ~/路徑/taiwan-subtitle-gui
python gui.py
```

**首次執行會自動檢查和安裝必要套件。**

1. 選擇影片或音訊檔
2. 等待轉錄完成
3. 字幕會儲存在輸入檔案的同一目錄（GUI 會顯示完整路徑）

---

## 功能

- **GUI**（推薦）：`python gui.py` — 圖形介面，一次即可完成
- **CLI**：`python transcribe.py <檔案>` — 命令列，適合批次處理

---

## 系統要求

| 項目 | 需求 |
|------|------|
| **硬體** | Apple Silicon (M1/M2/M3 系列) |
| **系統** | macOS 12.0+ |
| **Python** | 3.13.x（需透過 Homebrew 安裝） |
| **磁碟** | 5 GB 空閒（模型 ~2.5 GB） |
| **RAM** | 推薦 16 GB（6 GB 最低） |

### 不支援
- ❌ Intel Mac（效能會大幅下降）
- ❌ 即時轉錄（邊錄邊轉）
- ❌ 多語言混合

---

## 效能參考

在 M1 / 16 GB 環境測試：

| 音訊長度 | 轉錄時間 |
|---------|--------|
| 30 分鐘 | ~5-7 分鐘 |
| 1 小時 | ~10-15 分鐘 |
| 2 小時 | ~20-30 分鐘 |

實際時間取決於音訊品質、RAM 大小、磁碟速度。

---

## 自己架環境

**需要 Homebrew 和 Python 3.13**

```bash
# 1. 確認 Apple Silicon
uname -m  # 應顯示 arm64

# 2. 安裝 Homebrew（如未安裝）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 3. 安裝 Python 3.13
brew install python@3.13

# 4. 設定虛擬環境
/opt/homebrew/opt/python@3.13/bin/python3.13 -m venv .venv
source .venv/bin/activate

# 5. 安裝依賴
python -m pip install --upgrade pip
python -m pip install -r requirements.lock

# 6. 執行
python gui.py
```

---

## 下載打包版本

到 [Releases](https://github.com/Vincent8216/taiwan-subtitle-gui/releases) 下載 `TaiwanSubtitle-x.y.z.dmg`（無需 Python 環境）。

### 首次打開被 Gatekeeper 擋下？

```bash
xattr -dr com.apple.quarantine /Applications/TaiwanSubtitle.app
```

或右鍵點檔案 → 開啟。

---

## 測試全新安裝

無法在自己的電腦上測試「全新安裝流程」嗎？看 [TESTING_FRESH_INSTALL.md](TESTING_FRESH_INSTALL.md)。

---

## 已知限制

- **版本控制不完整**：某些間接依賴可能在不同機器變化
- **無開發者簽章**：打包版本需要手動解除隔離
- **模型降級無通知**：TEA-ASR 失敗會自動用 Qwen3（品質略降）

---

## 常見問題

### Q: 安裝很慢
**A**: mlx 和相關套件有幾百 MB，首次安裝需要時間。網路速度影響最大。

### Q: 轉錄時間很長
**A**: 見「效能參考」。M1/16GB 下 1 小時音訊約 10-15 分鐘。外接 USB 硬碟會更慢。

### Q: 字幕偏移或漏字
**A**: 音訊品質、口音、背景音會影響辨識。建議手動調整時間戳或檢查音檔。

### Q: Intel Mac 能用嗎？
**A**: 不支援。MLX 針對 Apple Silicon 最佳化，Intel 需改用原始 PyTorch 版本。

---

## 開發者

模型：[TEA-ASR](https://huggingface.co/Alkd/TEA-ASR-1.1-MLX-4bit)、[Qwen3 ForcedAligner](https://huggingface.co/mlx-community/Qwen3-ForcedAligner-0.6B-8bit)

框架：[MLX](https://github.com/ml-explore/mlx)、[CustomTkinter](https://github.com/TomSchimansky/CustomTkinter)
