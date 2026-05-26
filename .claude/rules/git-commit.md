---
# 無 paths — 全域規則
---

# Git Commit 規則

- Commit message 格式：`type: 描述`（英文冒號後一個空格）
- 描述使用**繁體中文**
- 有效的 type 類型：
  - `feat` — 新功能
  - `fix` — 修復 bug
  - `docs` — 文件變更
  - `style` — 格式調整（不影響邏輯）
  - `refactor` — 重構（無新功能也無 bug 修復）
  - `test` — 新增或修改測試
  - `chore` — 建構流程、工具設定等雜項
- 禁止 commit 以下檔案：
  - `.env`（含任何環境變數檔）
  - `database.sqlite`、`database.sqlite-shm`、`database.sqlite-wal`
  - `*.lock` 以外的敏感設定
- 不在 commit message 中加入 `Co-Authored-By` 標注
