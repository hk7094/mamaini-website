#!/bin/bash
# deploy-url-replace.sh
# 上線前執行：將所有 localhost:5173 替換為正式網域
# 使用方式：bash deploy-url-replace.sh

set -e

echo "🔄 開始替換 localhost URL → 正式網域..."

# 備份原始檔案
cp index.html index.html.bak
echo "✅ 已備份 index.html → index.html.bak"

# 執行替換
sed -i '' 's|http://localhost:5173|https://app.mamaini.com.tw|g' index.html

# 驗證替換結果
REMAINING=$(grep -c 'localhost:5173' index.html || true)
if [ "$REMAINING" -eq 0 ]; then
  echo "✅ 替換完成！已無 localhost URL"
else
  echo "⚠️ 仍有 $REMAINING 處 localhost URL 未替換，請手動確認"
fi

echo ""
echo "📋 請執行以下指令確認結果："
echo "   grep -n 'localhost' index.html"
echo "   grep -n 'app.mamaini.com.tw' index.html | head -20"
