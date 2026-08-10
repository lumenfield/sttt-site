# STTT 部署指南

## 快速部署到Cloudflare Pages

### 方式一：手动部署（推荐MVP）

1. 登录 https://dash.cloudflare.com
2. Pages → Create a project
3. 选择 "Direct upload"
4. 上传 `/mnt/data/STTT/sttt-site/` 目录
5. 项目名：`sttt-site`
6. 生产分支：`main`
7. 自定义域名：`lumenfield.work`

### 方式二：Git部署（自动化）

```bash
# 1. 创建GitHub仓库
git init
git add .
git commit -m "Initial STTT website"
git push -u origin main

# 2. 连接Cloudflare Pages
# 在Dashboard中连接GitHub仓库
# 自动构建部署
```

## 后续配置

### Google AdSense
1. 访问 https://www.google.com/adsense
2. 提交网站审核
3. 获取广告代码
4. 替换 `index.html` 中的 `ca-pub-XXXXXXXXXXXXXXXX`

### Giscus评论
1. 访问 https://giscus.app
2. 配置GitHub仓库
3. 获取嵌入代码
4. 替换 `index.html` 中的giscus配置

## 文件结构

```
sttt-site/
├── index.html          # 首页
├── architecture.html   # 架构设计
├── css/
│   └── style.css       # 样式表
├── js/
│   └── main.js         # 交互脚本
└── content/
    └── about.md        # 内容文件
```

## 更新流程

```bash
# 1. 修改代码
cd /mnt/data/STTT/sttt-site
# ... 编辑文件 ...

# 2. 重新部署
# 手动上传 或 Git push
```
