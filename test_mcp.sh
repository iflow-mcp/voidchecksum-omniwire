#!/bin/bash
echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"1"}}}' | node /app/auto-mcp-upload/data/26295/dist/mcp/index.js --stdio --no-sync 2>/dev/null > /tmp/init_response.json

echo '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' | node /app/auto-mcp-upload/data/26295/dist/mcp/index.js --stdio --no-sync 2>/dev/null > /tmp/tools_response.json

if [ -f /tmp/tools_response.json ]; then
    tool_count=$(cat /tmp/tools_response.json | jq -r '.result.tools | length' 2>/dev/null)
    if [ "$?" -eq 0 ]; then
        echo "✅ 成功获取到 $tool_count 个工具"
        exit 0
    else
        echo "❌ 无法解析工具数量"
        exit 1
    fi
else
    echo "❌ 未收到响应"
    exit 1
fi