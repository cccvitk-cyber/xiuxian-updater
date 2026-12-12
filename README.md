# xiuxian-updater

修仙面板與桌寵的更新檔。

- `update.json`：最新版本號、更新說明、下載網址。
- `check-update.ps1`：桌寵開機時呼叫，比版本、有新版就提示下載。

## 怎麼發布新版本
1. 把新版的桌寵包壓成 zip，命名 `xiaonvpeng-zhuopeng.zip`。
2. 在 Releases 建一個 tag（例如 `v1.0.1`），把 zip 掛上去。
3. 改 `update.json` 的 `version`、`notes`、`published`。
