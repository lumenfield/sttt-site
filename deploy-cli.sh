#!/bin/bash
# Cloudflare Pages CLI部署脚本

CF_TOKEN="${1}"
CF_ACCOUNT_ID="${2}"
PROJECT_NAME="sttt-site"
DIST_DIR="./"

echo "================================"
echo "Cloudflare Pages 部署脚本"
echo "================================"
echo ""

# 检查API Token
if [ -z "${CF_TOKEN}" ]; then
    echo "错误: 未提供API Token"
    echo "用法: $0 <CF_TOKEN> <CF_ACCOUNT_ID>"
    exit 1
fi

# 检查Account ID
if [ -z "${CF_ACCOUNT_ID}" ]; then
    echo "错误: 未提供Account ID"
    echo "获取Account ID: https://dash.cloudflare.com"
    exit 1
fi

echo "项目: ${PROJECT_NAME}"
echo "账户: ${CF_ACCOUNT_ID}"
echo "部署目录: ${DIST_DIR}"
echo ""

# 创建项目（如果不存在）
echo "1. 创建Pages项目..."
curl -s -X POST "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/pages/projects" \
    -H "Authorization: Bearer ${CF_TOKEN}" \
    -H "Content-Type: application/json" \
    -d '{"name":"'"${PROJECT_NAME}"'","production_branch":"main"}'

echo ""
echo ""
echo "2. 上传文件..."
echo "   请使用以下命令手动上传："
echo "   curl -X POST \"https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/pages/projects/${PROJECT_NAME}/deployments\" \\"
echo "     -H \"Authorization: Bearer ${CF_TOKEN}\" \\"
echo "     -F \"files=@${DIST_DIR}index.html\" \\"
echo "     -F \"files=@${DIST_DIR}css/style.css\" \\"
echo "     -F \"files=@${DIST_DIR}js/main.js\""
echo ""
echo "================================"
echo "完成！请在Dashboard确认部署状态"
echo "================================"
