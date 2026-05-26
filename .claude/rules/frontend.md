---
paths:
  - "views/**"
  - "public/js/**"
---

# 前端/模板規則

- EJS 模板檔案命名使用 kebab-case（order-detail.ejs、product-detail.ejs）
- 前端 JS 檔案命名使用 kebab-case（admin-products.js、header-init.js）
- EJS 模板使用 <%- include('../partials/...') %> 引入共用 partials
- 前台頁面使用 views/layouts/front.ejs，後台頁面使用 views/layouts/admin.ejs
- 使用 public/js/api.js 的 fetch wrapper 進行 API 呼叫，不直接呼叫原生 fetch
- 使用 public/js/auth.js 管理 JWT localStorage，不直接操作 localStorage
- 輸出使用者輸入使用 EJS 的 <%= %> 自動 HTML 編碼，避免 XSS
- Toast 通知使用 public/js/notification.js 的函式
