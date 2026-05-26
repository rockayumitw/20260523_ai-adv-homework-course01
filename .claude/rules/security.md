---
# 無 paths — 全域規則
---

# 安全性規則

- `JWT_SECRET` 只能從 `process.env.JWT_SECRET` 取得，禁止硬編碼任何 secret 值
- bcrypt 雜湊 salt rounds：生產環境 10，測試環境（NODE_ENV=test）1。不可低於 10 用於生產
- 所有資料庫查詢使用 prepared statements，禁止拼接字串到 SQL
- `Authorization` header 中的 Bearer token 無效時直接回 401，不可 fallback 至其他認證方式（cart 的雙模式除外，但也僅限 header 完全不存在時）
- CORS origin 從 `process.env.FRONTEND_URL` 取得，不可設定為 `*`（萬用字元）
- 密碼欄位（`password_hash`）不可出現在任何 API 回應的 `data` 中
- 使用者輸入在存入 DB 前需驗證格式（如 email regex），但不要對 DB 讀出的資料做 sanitize（防止雙重處理）
- 不在 `app.js` 或路由中暴露 stack trace，錯誤由 `src/middleware/errorHandler.js` 統一處理
