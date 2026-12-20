#!/bin/bash
set -e
cd "$(dirname "$0")"

if [ ! -d ".venv" ]; then
    echo "ERROR: 虛擬環境不存在 (.venv 目錄缺失)"
    echo "請先按照 README 的指示設定環境"
    exit 1
fi

source .venv/bin/activate
python gui.py
