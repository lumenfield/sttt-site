# STTT网站手动部署指南

## 方案一：Cloudflare Pages Direct Upload（推荐）

### 步骤

1. **登录Cloudflare Dashboard**
   - 访问 https://dash.cloudflare.com
   - 使用你的账户登录

2. **进入Pages**
   - 左侧菜单点击 "Pages"
   - 点击 "Create a project"

3. **选择Direct Upload**
   - 点击 "Direct Upload" 按钮
   - 不要选择Git集成（除非你想用Git部署）

4. **上传文件**
   - 点击 "Add files" 按钮
   - 选择整个 `/mnt/data/STTT/sttt-site/` 目录
   - 或者逐个上传以下文件：
     - index.html
     - architecture.html
     - css/style.css
     - js/main.js
     - README.md
     - DEPLOY.md

5. **项目设置**
   - 项目名：`sttt-site`
   - 生产分支：`main`
   - 构建命令：留空（静态文件无需构建）
   - 输出目录：`.` 或 `/` （根目录）

6. **自定义域名**
   - 部署完成后，进入项目设置
   - 点击 "Custom domains"
   - 添加 `lumenfield.work`
   - 按照提示配置DNS记录

7. **完成**
   - 网站将在 https://sttt-site.pages.dev 可用
   - 自定义域名 lumenfield.work 需要等待DNS生效

---

## 方案二：使用wrangler CLI

### 安装wrangler

```bash
npm install -g wrangler
```

### 登录

```bash
wrangler login
```

### 创建项目配置

创建 `wrangler.toml`：

```toml
name = "sttt-site"
type = "javascript"
account_id = "YOUR_ACCOUNT_ID"
workers_dev = true
route = ""
zone_id = ""

[pages]
bucket = "."
entry_point = "processors/index.ts"
build_command = ""
build_output_path = "."
```

### 部署

```bash
wrangler pages deploy /mnt/data/STTT/sttt-site
```

---

## 方案三：GitHub + Cloudflare Pages自动部署

### 1. 创建GitHub仓库

```bash
cd /mnt/data/STTT
git init sttt-site
cd sttt-site
git add .
git commit -m "Initial STTT website"
git remote add origin https://github.com/YOUR_USERNAME/sttt-site.git
git push -u origin main
```

### 2. 连接Cloudflare Pages

1. Cloudflare Dashboard → Pages
2. "Connect to Git"
3. 选择GitHub仓库 `sttt-site`
4. 项目设置：
   - 项目名：`sttt-site`
   - 生产分支：`main`
   - 构建命令：留空
   - 输出目录：`.`

### 3. 自动部署

每次push到main分支，Cloudflare会自动构建和部署

---

## 后续配置

### Google AdSense

1. 访问 https://www.google.com/adsense
2. 提交网站审核（需要网站有内容）
3. 审核通过后获取广告代码
4. 替换 `index.html` 中的：
   ```html
   <script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-XXXXXXXXXXXXXXXX"
       crossorigin="anonymous"></script>
   ```

### Giscus评论系统

1. 访问 https://giscus.app
2. 配置：
   - Repository: 你的GitHub仓库
   - Category: General（或创建新分类）
   - 其他保持默认
3. 获取嵌入代码
4. 替换 `index.html` 中的 `<script src="https://giscus.app/client.js"...>` 部分

---

## 验证部署

部署完成后，访问：
- https://sttt-site.pages.dev
- https://lumenfield.work（等待DNS生效）

检查：
- [ ] 首页正常显示
- [ ] 导航链接有效
- [ ] 移动端响应式正常
- [ ] 评论区加载正常（如果已配置）
- [ ] 广告正常显示（如果已配置）

---

## 故障排除

### DNS不生效
- 等待24-48小时DNS propagation
- 检查Cloudflare DNS设置
- 确认Nameservers已更新

### 404错误
- 检查上传的文件是否正确
- 确认输出目录配置为根目录

### 构建失败
- 静态网站无需构建
- 确保所有文件已上传

---

**需要帮助？** 在Cloudflare Community Forum提问或查看文档：
https://developers.cloudflare.com/pages/
