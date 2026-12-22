#!/bin/bash

echo "  "
echo "===== IPTV SERVER MONITOR ====="
echo "Date: $(date)"

echo ""
echo "Checking IPTV server..."

if curl -s -o /dev/null -w "%{http_code}"\
  http://10.0.0.39:8080/channels.m3u | gr>
then
  echo "STATUS: ONLINE"
else
  echo "STATU: OFFLINE OR ERROR"
fi

echo ""
echo "Checking Python process..."

ps aux | grep '[p]ython3 server.py'
