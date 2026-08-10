# STTT网站部署指南

## 当前状态

✅ 网站MVP已完成
- 文件位置: `/mnt/data/STTT/sttt-site/`
- 包含: index.html, architecture.html, css/style.css, js/main.js

⚠️ API部署问题
- 令牌验证失败，可能是权限不足
- 需要使用**手动部署**方式

---

## 方式一：Cloudflare Pages Direct Upload（推荐）

### 步骤

1. **登录Cloudflare Dashboard**
   ```
   https://dash.cloudflare.com
   ```

2. **进入Pages**
   - 左侧菜单点击 "Pages"
   - 点击 "Create a project"

3. **选择Direct Upload**
   - 点击 "Direct Upload" 按钮

4. **上传文件**
   - 点击 "Add files"
   - 选择以下文件上传：
     - index.html
     - architecture.html
     - css/style.css
     - js/main.js
     - README.md
     - DEPLOY.md

5. **项目设置**
   - 项目名: `sttt-site`
   - 生产分支: `main`
   - 构建命令: 留空
   - 输出目录: `.`

6. **自定义域名**
   - 部署完成后进入项目设置
   - 点击 "Custom domains"
   - 添加 `lumenfield.work`
   - 按照提示配置DNS

7. **完成**
   - 访问: https://sttt-site.pages.dev
   - 等待DNS生效后: https://lumenfield.work

---

## 方式二：Git自动部署

### 步骤

1. **创建GitHub仓库**
   ```bash
   cd /mnt/data/STTT
   git init sttt-site
   cd sttt-site
   git add .
   git commit -m "Initial STTT website"
   git remote add origin https://github.com/YOUR_USERNAME/sttt-site.git
   git push -u origin main
   ```

2. **连接Cloudflare Pages**
   - Pages → Create a project → Connect to Git
   - 选择GitHub仓库 `sttt-site`
   - 项目设置：
     - 项目名: `sttt-site`
     - 生产分支: `main`
     - 构建命令: 留空
     - 输出目录: `.`

3. **自动部署**
   - 每次push到main分支，自动部署

---

## 后续配置

### Google AdSense

1. 访问 https://www.google.com/adsense
2. 提交网站审核
3. 获取广告代码
4. 替换 `index.html` 中的：
   ```html
   <script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-XXXXXXXXXXXXXXXX"
       crossorigin="anonymous"></script>
   ```

### Giscus评论

1. 访问 https://giscus.app
2. 配置GitHub仓库
3. 获取嵌入代码
4. 替换 `index.html` 中的giscus配置

---

## 文件清单

```
sttt-site/
├── index.html          # 首页（6.9KB）
├── architecture.html   # 架构设计页（2.9KB）
├── css/
│   └── style.css       # 样式表（309行）
├── js/
│   └── main.js         # 交互脚本（51行）
├── content/
│   └── about.md        # 内容文件
├── DEPLOY.md           # 快速部署指南
├── MANUAL_DEPLOY.md    # 详细手动部署步骤
├── deploy.sh           # 部署脚本
└── README.md           # 项目说明
```

---

## 验证清单

部署完成后检查：

- [ ] 首页正常显示
- [ ] 导航链接有效
- [ ] 移动端响应式正常
- [ ] 评论系统加载正常（如果已配置）
- [ ] 广告正常显示（如果已配置）
- [ ] 自定义域名lumenfield.work生效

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

**需要帮助？**
- Cloudflare文档: https://developers.cloudflare.com/pages/
- Giscus文档: https://giscus.app
- Google AdSense帮助: https://support.google.com/adsense
