# GitHub认证配置指南

## 当前状态

- 远程仓库：https://github.com/STTT/sttt-site.git
- 代码已提交到本地master分支
- 待推送：17个文件（10篇博客+部署配置）

## 认证方式（三选一）

### 方式1：GitHub CLI（推荐）

```bash
# 1. 安装gh CLI
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update && sudo apt install gh -y

# 2. 登录GitHub
gh auth login
# 选择：HTTPS → Yes → GitHub.com → Login with a web browser

# 3. 推送代码
cd /home/ai/STTT/sttt-site
git push origin master
```

### 方式2：Personal Access Token

```bash
# 1. 生成Token
# 访问 https://github.com/settings/tokens → Generate new token (classic)
# 勾选：repo（全量）
# 复制生成的Token

# 2. 推送代码（替换YOUR_TOKEN）
cd /home/ai/STTT/sttt-site
git remote set-url origin https://YOUR_TOKEN@github.com/STTT/sttt-site.git
git push origin master

# 3. 恢复安全设置（推送后）
git remote set-url origin https://github.com/STTT/sttt-site.git
```

### 方式3：SSH密钥

```bash
# 1. 生成SSH密钥
ssh-keygen -t ed25519 -C "stos@lumenfield.work"
cat ~/.ssh/id_ed25519.pub  # 复制公钥

# 2. 添加到GitHub
# 访问 https://github.com/settings/ssh/new
# Title: STOS Agent
# Key: 粘贴公钥

# 3. 切换远程仓库为SSH
cd /home/ai/STTT/sttt-site
git remote set-url origin git@github.com:STTT/sttt-site.git
git push origin master
```

## 推送后自动部署

GitHub推送后，GitHub Actions会自动：
1. 触发 workflow（.github/workflows/deploy.yml）
2. 构建静态网站
3. 部署到 GitHub Pages
4. 提供访问地址：https://sttt.github.io/sttt-site

## GitHub Pages配置

推送成功后，需要配置GitHub Pages：

1. 访问 https://github.com/STTT/sttt-site/settings/pages
2. Source 选择 "Deploy from a branch"
3. Branch 选择 "master" 和 "/ (root)"
4. 点击 Save

## 自定义域名（可选）

如需使用 lumenfield.work 域名：

1. 在GitHub Pages设置中添加自定义域名
2. 在Cloudflare DNS中添加CNAME记录：
   - 名称：sttt
   - 内容：sttt.github.io
   - proxy状态：Proxied

---

**当前代码状态**：已提交，等待认证后推送
