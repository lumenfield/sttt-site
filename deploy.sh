#!/bin/bash
# STTT网站部署脚本 - Cloudflare Pages Direct Upload

CF_TOKEN="[REDACTED_BEARER]"
CF_ACCOUNT_ID=""
PROJECT_NAME="sttt-site"
SITE_DIR="/mnt/data/STTT/sttt-site"

echo "================================"
echo "STTT网站部署脚本"
echo "================================"
echo ""

# 检查目录
if [ ! -d "${SITE_DIR}" ]; then
    echo "错误: 网站目录不存在: ${SITE_DIR}"
    exit 1
fi

# 检查必需文件
REQUIRED_FILES="index.html css/style.css js/main.js"
for f in ${REQUIRED_FILES}; do
    if [ ! -f "${SITE_DIR}/${f}" ]; then
        echo "错误: 缺少必需文件: ${f}"
        exit 1
    fi
done
echo "✓ 必需文件检查通过"
echo ""

# 获取Account ID（需要用户手动输入或从Dashboard获取）
echo "请提供你的Cloudflare Account ID:"
echo "获取方式: 登录 https://dash.cloudflare.com → 右上角账户图标 → Account ID"
read -p "Account ID: " CF_ACCOUNT_ID

if [ -z "${CF_ACCOUNT_ID}" ]; then
    echo "错误: 未提供Account ID"
    exit 1
fi

echo ""
echo "================================"
echo "部署配置"
echo "================================"
echo "Account ID: ${CF_ACCOUNT_ID}"
echo "项目名: ${PROJECT_NAME}"
echo "网站目录: ${SITE_DIR}"
echo ""

# 创建项目
echo "1. 创建Pages项目..."
PROJECT_RESPONSE=$(curl -s -X POST "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/pages/projects" \
    -H "Authorization: Bearer ${CF_TOKEN}" \
    -H "Content-Type: application/json" \
    -d '{"name":"'"${PROJECT_NAME}"'","production_branch":"main"}')

echo "${PROJECT_RESPONSE}" | python3 -m json.tool 2>/dev/null || echo "${PROJECT_RESPONSE}"
echo ""

# 上传文件（需要用户手动操作）
echo "2. 上传文件"
echo "================================"
echo "请使用以下命令上传文件："
echo ""
echo "方式A: 使用Cloudflare Dashboard（推荐）"
echo "1. 访问 https://dash.cloudflare.com → Pages"
echo "2. 找到项目 '${PROJECT_NAME}'"
echo "3. 点击 'Deploy manually'"
echo "4. 上传 ${SITE_DIR} 目录下的所有文件"
echo ""
echo "方式B: 使用curl命令"
echo "cd ${SITE_DIR}"
echo "curl -X POST \"https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/pages/projects/${PROJECT_NAME}/deployments\" \\"
echo "  -H \"Authorization: Bearer ${CF_TOKEN}\" \\"
echo "  -F \"files=@index.html\" \\"
echo "  -F \"files=@css/style.css\" \\"
echo "  -F \"files=@js/main.js\" \\"
echo "  -F \"files=@architecture.html\""
echo ""
echo "================================"
echo "完成！"
echo "================================"
echo ""
echo "部署后访问: https://${PROJECT_NAME}.pages.dev"
echo "配置自定义域名: lumenfield.work"
