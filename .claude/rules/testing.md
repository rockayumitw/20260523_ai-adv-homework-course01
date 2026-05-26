---
paths:
  - "tests/**"
---

# 測試規則

- 測試框架：Vitest 2 + Supertest
- 測試不可並行（fileParallelism: false），因共用同一 SQLite DB，執行順序固定
- 測試檔案執行順序：auth → products → cart → orders → adminProducts → adminOrders → ecpay
- 新測試檔案必須加入 vitest.config.js 的 sequence.files 陣列（加在末尾）
- 使用 tests/setup.js 的輔助函式：app、request、getAdminToken()、registerUser(overrides)
- NODE_ENV=test 時 bcrypt rounds 自動降為 1（加速測試），勿在測試中硬編碼 rounds
- 測試不清除 DB 狀態（無 afterAll cleanup），不可任意調換執行順序
