# 測試全新安裝流程

當全新電腦（沒有任何 Python 套件）首次執行 `taiwan-subtitle-gui` 時的自動安裝流程驗證。

---

## 快速測試（5 分鐘）

### 步驟 1：建立全新虛擬環境

```bash
# 建立純淨環境（只有 pip）
python3.13 -m venv ~/test-fresh-install
source ~/test-fresh-install/bin/activate

# 驗證：此時應該只有 pip，其他一概沒裝
python -c "
import importlib.util
for d in ['customtkinter', 'mlx', 'numpy', 'soundfile', 'opencc']:
    spec = importlib.util.find_spec(d)
    print(f'{d}: {\"✅\" if spec else \"❌\"}')"
```

### 步驟 2：執行 GUI

```bash
cd /path/to/taiwan-subtitle-gui
python gui.py
```

---

## 預期行為

**第一次執行時：**
1. 偵測到缺少 customtkinter
2. DependencyBootstrap 窗口彈出（純 tkinter 安裝界面）
3. 顯示 9 個缺失的套件清單（7 個 Python 套件 + 2 個二進制工具）
4. 點「▶ 開始安裝」按鈕
5. 自動執行 `pip install -r requirements.lock` 和 Homebrew 安裝
6. 安裝完成後按「✓ 完成並進入」
7. GUI 重啟進入正式 ModernTranscribeApp

---

## DependencyBootstrap 窗口

```
┌─────────────────────────────────────┐
│ 🛠️ 初始設定                          │
├─────────────────────────────────────┤
│ 首次執行需要安裝必要的 Python 套件   │
│                                     │
│ 必要套件：                           │
│ ├─ ❌ customtkinter                │
│ ├─ ❌ mlx                          │
│ ├─ ❌ mlx-audio                    │
│ ├─ ❌ numpy                        │
│ ├─ ❌ soundfile                    │
│ ├─ ❌ opencc                       │
│ ├─ ❌ huggingface-hub              │
│ ├─ ❌ ffmpeg (Homebrew)            │
│ └─ ❌ ffprobe (Homebrew)           │
│                                     │
│ [▶ 開始安裝] [⟲ 重新檢查] [✓ ...]│
│                                     │
│ 安裝進度：                           │
│ Collecting numpy...                 │
│ ...                                 │
└─────────────────────────────────────┘
```

---

## 驗證清單

- [ ] DependencyBootstrap 窗口彈出
- [ ] 9 個缺失套件列表正確顯示（7 個 Python + 2 個 Homebrew）
- [ ] 點「開始安裝」能執行安裝
- [ ] 安裝進度在日誌區顯示
- [ ] 安裝完成後能自動重啟
- [ ] 重啟後進入正式 ModernTranscribeApp
- [ ] 正式 GUI 顯示「✅ 系統套件：全部就緒（9/9）」

---

## 清理測試環境

```bash
rm -rf ~/test-fresh-install
```

---

## 如果安裝失敗

檢查：
1. **網路連線** — pip 需要下載套件
2. **磁碟空間** — 需要 ~1 GB 空間
3. **Python 版本** — 必須是 3.13.x
4. **權限** — pip 需要寫入權限到虛擬環境

窗口會顯示完整的 pip 輸出，複製錯誤訊息回報到 Issues。
