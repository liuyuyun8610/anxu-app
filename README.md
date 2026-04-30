# 案序制作 · 行銷網站

> 設計是你的語言，管理是你的態度

專為台灣室內設計師打造的專案管理 SaaS。施工進度、追加減記錄、收款狀況——透過一個連結，讓業主隨時掌握。

## 結構

```
/index.html      行銷首頁（landing page）
/payment.html    付費試用頁面
/assets/         靜態資源（之後放 logo、圖片）
/vercel.json     部署設定（cleanUrls 讓 /payment.html → /payment）
HANDOVER.md      品牌、規格、待辦事項交接文件
```

## 開發

純 HTML / CSS，沒有 build step。直接打開 `index.html` 預覽即可。

## 部署

接到 Vercel 自動部署。`main` 分支 push 後 30-60 秒上線。

## 路徑

- `/`         → `index.html`
- `/payment` → `payment.html`（cleanUrls 啟用，省略 `.html`）

## 待辦

見 `HANDOVER.md`「待完成項目」段。
