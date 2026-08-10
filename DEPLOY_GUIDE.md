# STTT网站部署指南

## 当前状态

| 项目 | 状态 |
|:-----|:----:|
| 网站MVP | ✅ 完成 |
| Pages项目 | ✅ 已创建 |
| DNS配置 | ✅ 已完成 |
| 文件上传 | ❌ API失败，需手动上传 |

---

## 手动上传步骤（推荐）

### 方法1：Cloudflare Dashboard（最简单）

1. **访问**：https://dash.cloudflare.com/pages/view/sttt-site/deployments/new

2. **点击** "Add files" 按钮

3. **上传以下文件**：
   ```
   /mnt/data/STTT/sttt-site/
   ├── index.html
   ├── architecture.html
   ├── css/style.css
   ├── js/main.js
   ├── README.md
   └── DEPLOY.md
   ```

4. **点击** "Deploy" 按钮

5. **等待** 1-2分钟完成部署

6. **访问**：https://sttt-site.pages.dev

---

### 方法2：GitHub自动部署（推荐长期使用）

#### 步骤1：创建GitHub仓库

1. 访问 https://github.com/new
2. 仓库名：`sttt-site`
3. 设为 Public
4. 不要初始化README
5. 点击 "Create repository"

#### 步骤2：推送代码

```bash
cd /mnt/data/STTT/sttt-site
git init
git add .
git commit -m "Initial STTT website"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/sttt-site.git
git push -u origin main
```

#### 步骤3：连接Cloudflare Pages

1. 访问 https://dash.cloudflare.com/pages
2. 找到 `sttt-site` 项目
3. 点击 "Connect to Git"
4. 选择刚创建的GitHub仓库
5. 项目设置：
   - 项目名：sttt-site
   - 生产分支：main
   - 构建命令：留空
   - 输出目录：`.`
6. 点击 "Save and Deploy"

---

## DNS配置（已完成）

✅ CNAME记录已存在：
- Name: lumenfield.work
- Content: sttt-site.pages.dev
- Proxied: On

---

## 访问地址

- **Pages默认**：https://sttt-site.pages.dev
- **自定义域名**：https://lumenfield.work

---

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

---

**需要帮助？** 请告诉我你选择哪种上传方式。
