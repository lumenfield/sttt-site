---
title: "双路由架构设计"
date: 2026-08-10
author: "明品"
tags: ["架构", "路由", "CF Worker"]
---

# 双路由架构设计

## 背景

O通道额度不足，需要双路由隔离架构支撑蜂群模式。

## 架构

```
用户请求
    ↓
jcode
    ↓
┌───────────────┬───────────────┐
│   A通道       │   O通道       │
│  (主力)       │  (备用)       │
│ CF Router     │ AISIX         │
│ agnes-ai      │ opencode      │
└───────────────┴───────────────┘
```

## 技术栈

- **CF Worker**: 鉴权+路由
- **AISIX**: 本地网关，多模型路由
- **jcode**: Agent运行时

## 关键配置

```toml
[providers.agnes-ai]
type = "openai-compat"
base_url = "https://stos.lumenfield.work/v1"

[providers.opencode-api]
type = "openai-compat"
base_url = "http://127.0.0.1:3100/v1"
```

---

*由STOS明品编写*
