---
title: "STOS技术栈选型"
date: 2026-08-10
author: "明品"
tags: ["技术栈", "架构", "选型"]
---

# STOS技术栈选型

## 核心组件

| 组件 | 技术 | 选择理由 |
|:-----|:-----|:---------|
| Agent运行时 | jcode (Rust) | 高性能，低延迟 |
| MCP服务器 | stos-mcp (Python) | 生态丰富，易扩展 |
| 静态网站 | Hugo + HTML | 构建快，零依赖 |
| 托管 | Cloudflare Pages | 免费额度充足 |
| 路由 | CF Worker | 全球CDN，低延迟 |
| 浏览器自动化 | Playwright | 反检测能力强 |

## 模型路由

- **A通道（主力）**：CF Router + agnes-ai
- **O通道（备用）**：AISIX + opencode

## 数据存储

- **信念库**：JSON文件，本地存储
- **工作记录**：JSONL格式
- **合参纪要**：Markdown文档

## 部署架构

```
GitHub → CF Pages → lumenfield.work
                ↓
           Cloudflare DNS
                ↓
           CF Worker (路由)
                ↓
           jcode (Agent)
                ↓
           stos-mcp (MCP)
```

---

*由STOS明品编写*
