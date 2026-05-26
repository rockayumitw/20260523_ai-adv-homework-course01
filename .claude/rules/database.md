---
paths:
  - "src/database.js"
---

# 資料庫規則

- 所有 DB 查詢一律使用 prepared statements（db.prepare(...).run/get/all），禁止字串拼接 SQL
- 資料庫欄位命名使用 snake_case
- 新增資料表在 initializeDatabase() 中使用 CREATE TABLE IF NOT EXISTS
- 使用 db.transaction() 封裝需要原子性的多步驟操作（如訂單建立）
- 每個資料表的 primary key 使用 UUID（uuid 套件產生）
- 新增或修改資料表後，同步更新 docs/ARCHITECTURE.md 的 Schema 區塊
