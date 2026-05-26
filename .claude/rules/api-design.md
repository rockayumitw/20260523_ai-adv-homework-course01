---
paths:
  - "src/routes/**"
---

# API 設計規則

- 所有 API 回應使用統一格式：`{ data, error, message }`，data 失敗時為 null，error 成功時為 null
- error 欄位使用 SCREAMING_SNAKE_CASE 錯誤碼（UNAUTHORIZED、NOT_FOUND、VALIDATION_ERROR 等）
- message 欄位使用繁體中文說明
- 路由路徑使用 kebab-case（/api/admin/products、/api/orders/:id/pay）
- 所有路由必須加上 `@openapi` JSDoc 標注，參考現有路由格式
- 需要 JWT 的路由掛載 authMiddleware；需要管理員的路由同時掛載 authMiddleware + adminMiddleware
- Bearer token 無效時直接回 401，不 fallback 至其他認證方式
